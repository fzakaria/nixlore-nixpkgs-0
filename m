From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.13.0 -> 8.14.0
Date: Sun, 14 Jun 2026 08:19:10 +0000
Message-ID: <531481.rc3409240567@nixpkgs.nixlore.dev>
In-Reply-To: <531481.patch.9f0e511369be@nixpkgs.nixlore.dev>
References: <531481@nixpkgs.nixlore.dev> <531481.patch.9f0e511369be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531481#discussion_r3409240567
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -97,6 +97,32 @@ stdenv.mkDerivation (finalAttrs: {
>        revert = true;
>        hash = "sha256-WZsN2qm6lX121bDf7SoN75flXtCTmPPpwtHK0ayjkPc=";
>      })
> +
> +    # https://github.com/NixOS/nixpkgs/blob/8e689a91c5b4e47b57dee488dd7e319cc704eb9d/pkgs/applications/networking/browsers/chromium/common.nix#L620-L623
> +    # clang++: error: unknown argument: '-fno-lifetime-dse'
> +    ./chromium-147-llvm-22.patch

Is there some underlying reason that we suddenly have so many patches here or is it a coincidence?
