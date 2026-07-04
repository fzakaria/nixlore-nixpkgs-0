From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunkit: 1.2.2 -> 1.3.2
Date: Sat, 04 Jul 2026 03:24:01 +0000
Message-ID: <537958.rc3522488337@nixpkgs.nixlore.dev>
In-Reply-To: <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
References: <537958@nixpkgs.nixlore.dev> <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537958#discussion_r3522488337
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -63,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/containers/krunkit";
>      license = lib.licenses.asl20;
>      platforms = [ "aarch64-darwin" ];
> +    mainProgram = "krunkit";

This is a logically separate change that we may want to backport independently, please put it in a separate commit. I don't think 1.3.0+ can be safely backported to release-26.05, at least without also bumping libkrun-efi.
