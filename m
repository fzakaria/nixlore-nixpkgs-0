From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunkit: 1.2.2 -> 1.3.2
Date: Sun, 05 Jul 2026 04:55:28 +0000
Message-ID: <537958.rc3524334389@nixpkgs.nixlore.dev>
In-Reply-To: <537958.rc3522487979@nixpkgs.nixlore.dev>
References: <537958@nixpkgs.nixlore.dev> <537958.rc3522487979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537958#discussion_r3524334389
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -52,9 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    dontStrip = true;
>  
>    passthru = {
> -    tests.boot = callPackage ./boot-test.nix {
> -      krunkit = finalAttrs.finalPackage;
> -    };
> +    tests.boot = callPackage ./boot-test.nix { krunkit = finalAttrs.finalPackage; };

I apologize, my editor auto formatted this line and I didn't realize.
