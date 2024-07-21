From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.quackosm: init at 0.8.2; python312Packages.{pyarrow-ops,parametrization,geohash}, geoarrow-c: init
Date: Sun, 21 Jul 2024 08:32:39 +0000
Message-ID: <328819.rc1685683328@nixpkgs.nixlore.dev>
In-Reply-To: <328819.patch.c15712b1a76e@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev> <328819.patch.c15712b1a76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819#discussion_r1685683328
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-pandas/default.nix b/pkgs/development/python-modules/geoarrow-pandas/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "geoarrow";
> +    repo = "geoarrow-python";
> +    rev = "refs/tags/${pname}-${version}";
> +    hash = "sha256-Ni+GKTRhRDRHip1us3OZPuUhHQCNU7Nap865T/+CU8Y=";
> +  };
> +
> +  sourceRoot = "${src.name}/${pname}";

```suggestion
  sourceRoot = "${src.name}/geoarrow-pandas";
```
