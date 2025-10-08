From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acc: fix build with cmake 4
Date: Wed, 08 Oct 2025 23:24:01 +0000
Message-ID: <449710.rc2415225498@nixpkgs.nixlore.dev>
In-Reply-To: <449710.patch.f97e0e3bd75e@nixpkgs.nixlore.dev>
References: <449710@nixpkgs.nixlore.dev> <449710.patch.f97e0e3bd75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449710#discussion_r2415225498
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acc/package.nix b/pkgs/by-name/ac/acc/package.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # Don't force static builds
>      ./disable-static.patch
> +    ./cmake-fix.patch

If this patch is already implemented upstream, just fetchpatch it.
