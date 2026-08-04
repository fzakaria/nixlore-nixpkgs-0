From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 15.0.1 -> 16.0.0
Date: Tue, 04 Aug 2026 01:59:49 +0000
Message-ID: <547936.rc3708918039@nixpkgs.nixlore.dev>
In-Reply-To: <547936.rc3706210441@nixpkgs.nixlore.dev>
References: <547936@nixpkgs.nixlore.dev> <547936.rc3706210441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547936#discussion_r3708918039
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
> @@ -127,16 +113,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.mesonBool "color-management-lcms" lcmsSupport)
>      (lib.mesonBool "demo-clients" demoSupport)
>      (lib.mesonBool "image-jpeg" jpegSupport)
>      (lib.mesonBool "image-webp" webpSupport)
> -    (lib.mesonBool "pipewire" pipewireSupport)
> -    (lib.mesonBool "remoting" remotingSupport)
> +    (lib.mesonBool "deprecated-pipewire" pipewireSupport)
> +    (lib.mesonBool "deprecated-remoting" remotingSupport)

Yeah seems to be the case with previously deprecated options. Changed.
