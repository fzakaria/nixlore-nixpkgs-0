From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-zfs: fix build by pinning nodejs to 22
Date: Sun, 28 Jun 2026 15:34:01 +0000
Message-ID: <530771.rc3488112041@nixpkgs.nixlore.dev>
In-Reply-To: <530771.patch.df78d4903871@nixpkgs.nixlore.dev>
References: <530771@nixpkgs.nixlore.dev> <530771.patch.df78d4903871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530771#discussion_r3488112041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -132,6 +136,18 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    # Fix tailwindcss require.cache bug (Node 22 + Vite 6 + Yarn PnP issue)

From just reading this comment I do not have any idea what this is about. Can we link some issue with context or expand the comment?
