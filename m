From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Sun, 08 Mar 2026 14:39:58 +0000
Message-ID: <494785.rc2901921229@nixpkgs.nixlore.dev>
In-Reply-To: <494785.rc2901805023@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.rc2901805023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2901921229
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -2,48 +2,53 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      makeBinaryWrapper
>      nodejs
>      pnpmConfigHook
> -    pnpm_9
> +    pnpm_10

Then I'd suggest that you pin to the same version for pnpmDeps.
