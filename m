From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Mon, 19 Oct 2026 13:25:20 +0000
Message-ID: <575988.rc4314347028@nixpkgs.nixlore.dev>
In-Reply-To: <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4314347028
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -48,7 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
>        chmod u+w,+x $TEMP/${installer.name}
>        patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $TEMP/${installer.name}
>      ''))
> -    (lib.concatStringsSep "\n")
> +    (lib.concatLines)

Please seperate this semantic change to a separate commit.
