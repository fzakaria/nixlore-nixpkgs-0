From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: fix build with gcc15
Date: Fri, 24 Apr 2026 16:51:08 +0000
Message-ID: <512681.rc3139146364@nixpkgs.nixlore.dev>
In-Reply-To: <512681.rc3139057264@nixpkgs.nixlore.dev>
References: <512681@nixpkgs.nixlore.dev> <512681.rc3139057264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512681#discussion_r3139146364
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/translatelocally/package.nix b/pkgs/by-name/tr/translatelocally/package.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./version_without_git.patch
> +    ./add_missing_include.patch

Sure. What filename do you think is most appropriate? I thought this name + patch content is already self-explanatory.
Will see if I can make an upstream PR. Though don't expect it to be propagated here soon as it's in a vendored library.
