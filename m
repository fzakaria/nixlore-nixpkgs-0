From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally: fix build with gcc15
Date: Fri, 24 Apr 2026 16:32:43 +0000
Message-ID: <512681.rc3139057264@nixpkgs.nixlore.dev>
In-Reply-To: <512681.patch.fc78c603199b@nixpkgs.nixlore.dev>
References: <512681@nixpkgs.nixlore.dev> <512681.patch.fc78c603199b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512681#discussion_r3139057264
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

Could you rename the patch file and/or add a comment, to bring more context here?

It would also be best to submit this fix upstream.

Other than that, looks good to me.
