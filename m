From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 4.6.1 -> 4.12.0
Date: Thu, 11 Dec 2025 14:37:06 +0000
Message-ID: <443808.rc2610839294@nixpkgs.nixlore.dev>
In-Reply-To: <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
References: <443808@nixpkgs.nixlore.dev> <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443808#discussion_r2610839294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
> @@ -10,22 +10,24 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-VcD3NwVrC75kLOJiIgrnzVpkBPhjxTmEFyKg/87wHGc=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-dJBZw8SzcNS0GGt9el4tiR7gc2DOajuUVfDukwrVPeQ=";
>    };
>  
>    nativeBuildInputs = [
>      installShellFiles

```suggestion
```
I don't think we are using them
