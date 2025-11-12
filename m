From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zzz: init at 0.2.0
Date: Wed, 12 Nov 2025 08:43:06 +0000
Message-ID: <460833.rc2517412292@nixpkgs.nixlore.dev>
In-Reply-To: <460833.patch.26e836795048@nixpkgs.nixlore.dev>
References: <460833@nixpkgs.nixlore.dev> <460833.patch.26e836795048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460833#discussion_r2517412292
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zz/zzz/package.nix b/pkgs/by-name/zz/zzz/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "zzz";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jirutka";
> +    repo = "zzz";
> +    rev = "v${version}";
> +    sha256 = "sha256-gm/fzhgGM2kns051PKY223uesctvMj9LmLc4btUsTt8=";

```suggestion
    tag = "v${version}";
    hash = "sha256-gm/fzhgGM2kns051PKY223uesctvMj9LmLc4btUsTt8=";
```
