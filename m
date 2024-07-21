From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.quackosm: init at 0.8.2; python312Packages.{pyarrow-ops,parametrization,geohash}, geoarrow-c: init
Date: Sun, 21 Jul 2024 08:34:37 +0000
Message-ID: <328819.rc1685683595@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819#discussion_r1685683595
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3ronpy/default.nix b/pkgs/development/python-modules/h3ronpy/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = [ rustPlatform.maturinBuildHook ];
> +
> +  dependencies = [ geoarrow-rs ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "Data science toolkit for the H3 geospatial grid ";

```suggestion
    description = "Data science toolkit for the H3 geospatial grid";
```
