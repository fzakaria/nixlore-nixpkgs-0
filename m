From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etterna: fix replay directory
Date: Mon, 23 Feb 2026 23:05:15 +0000
Message-ID: <483528.rc2843525388@nixpkgs.nixlore.dev>
In-Reply-To: <483528.patch.486b9ab87538@nixpkgs.nixlore.dev>
References: <483528@nixpkgs.nixlore.dev> <483528.patch.486b9ab87538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483528#discussion_r2843525388
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # https://github.com/etternagame/etterna/pull/1396
>      ./0001-Add-aarch64-linux-support.patch
> +    ./0002-replays-dir-fix.patch

Can we upstream this patch?
