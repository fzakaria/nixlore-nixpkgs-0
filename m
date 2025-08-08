From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mphidflash: init at version 1.8
Date: Fri, 08 Aug 2025 18:46:08 +0000
Message-ID: <426213.rc2263774340@nixpkgs.nixlore.dev>
In-Reply-To: <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
References: <426213@nixpkgs.nixlore.dev> <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426213#discussion_r2263774340
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mphidflash/package.nix b/pkgs/by-name/mp/mphidflash/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "mphidflash";
> +  version = "1.8-unstable-2020-05-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "AdamLaurie";
> +    repo = "mphidflash";
> +    rev = "d65bedd3f564a5d91b29e06b4a5885c32780acc5";
> +    sha256 = "sha256-akQjkkbGxkurBifTZuI+iVs8O2i8MM0LgMUYztg5hzE=";

```suggestion
    hash = "sha256-akQjkkbGxkurBifTZuI+iVs8O2i8MM0LgMUYztg5hzE=";
```
use hash for sri hash
