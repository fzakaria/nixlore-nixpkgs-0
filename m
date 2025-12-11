From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.xpad-noone: fix build
Date: Thu, 11 Dec 2025 10:02:33 +0000
Message-ID: <469622.rc2609957741@nixpkgs.nixlore.dev>
In-Reply-To: <469622.rc2607397689@nixpkgs.nixlore.dev>
References: <469622@nixpkgs.nixlore.dev> <469622.rc2607397689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469622#discussion_r2609957741
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
> @@ -23,6 +24,14 @@ stdenv.mkDerivation (finalAttr: {
>  
>    makeFlags = kernelModuleMakeFlags;
>  
> +  patches = [
> +    (fetchpatch2 {

On top of that, patches from unmerged pull requests should be vendored
