From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: fix build with gcc15
Date: Fri, 24 Apr 2026 19:56:37 +0000
Message-ID: <512681.rc3139993004@nixpkgs.nixlore.dev>
In-Reply-To: <512681.rc3139057264@nixpkgs.nixlore.dev>
References: <512681@nixpkgs.nixlore.dev> <512681.rc3139057264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512681#discussion_r3139993004
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/translatelocally/package.nix b/pkgs/by-name/tr/translatelocally/package.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./version_without_git.patch
> +    ./add_missing_include.patch

> Sure. What filename do you think is most appropriate? I thought this name + patch content is already self-explanatory.

Something like: gcc15_compat_vnd_marian_missing_include

> Will see if I can make an upstream PR. Though don't expect it to be propagated here soon as it's in a vendored library.

Indeed, we might need to have this patch here too for a while…
