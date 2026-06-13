From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pickleshare: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sat, 13 Jun 2026 17:09:48 +0000
Message-ID: <529269.rc3408300707@nixpkgs.nixlore.dev>
In-Reply-To: <529269.patch.0b248010ed2d@nixpkgs.nixlore.dev>
References: <529269@nixpkgs.nixlore.dev> <529269.patch.0b248010ed2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529269#discussion_r3408300707
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pickleshare/default.nix b/pkgs/development/python-modules/pickleshare/default.nix
> @@ -2,27 +2,32 @@
> [...]
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "87683d47965c1da65cdacaf31c8441d12b8044cdec9aca500cd78fc2c683afca";

```suggestion
    hash = "sha256-h2g9R5ZcHaZc2srzHIRB0SuARM3smspQDNePwsaDr8o=";
```
