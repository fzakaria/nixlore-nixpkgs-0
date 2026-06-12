From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: bump pnpmDeps.fetcherVersion to 4
Date: Fri, 12 Jun 2026 14:41:53 +0000
Message-ID: <529470.rc3404155044@nixpkgs.nixlore.dev>
In-Reply-To: <529470.patch.0e860e93412b@nixpkgs.nixlore.dev>
References: <529470@nixpkgs.nixlore.dev> <529470.patch.0e860e93412b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529470#discussion_r3404155044
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
> @@ -77,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        src
>        ;
>      pnpm = pnpm_11;
> -    fetcherVersion = 3;
> +    fetcherVersion = 4;
>      sourceRoot = "source";
>      hash = "sha256-zl+ZrI21EnMBeMInKvEkUObiZ0OA5SJLJjnHwu/Dagc=";

This must be changed
