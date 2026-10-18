From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kime: 3.1.1 -> 3.2.0
Date: Sun, 18 Oct 2026 13:21:55 +0000
Message-ID: <566861.rc4307181875@nixpkgs.nixlore.dev>
In-Reply-To: <566861.patch.a83d8ea2dfc0@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev> <566861.patch.a83d8ea2dfc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861#discussion_r4307181875
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
> @@ -49,15 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-FP7uHsLVozB6kpwCuNFrYY2j6RQUL6n41hfvlFN5/qI=";
>    };
>  
> +  patches = [
> +    # Qt5 input context discovery fix from upstream #785, merged after the 3.2.0 release.
> +    (fetchpatch {
> +      url = "https://github.com/Riey/kime/commit/bf443176f2eb49899daf819618c0be322cba3d55.patch";

https://github.com/user-attachments/assets/cacfe627-fba9-49ba-a3da-cba59ec9c961

it may go 404, please use a merged commit or vendor a patch
