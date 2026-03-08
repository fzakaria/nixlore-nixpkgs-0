From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Sun, 08 Mar 2026 13:07:58 +0000
Message-ID: <494785.rc2901807410@nixpkgs.nixlore.dev>
In-Reply-To: <494785.rc2901805023@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.rc2901805023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2901807410
X-GitHub-Login: DaVinci42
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

followed your comment above from doc:
> It is highly recommended to use a pinned version of pnpm (i.e., pnpm_9 or pnpm_10), to increase future reproducibility.
