From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonoid: 0.3.10 -> 0.3.21
Date: Thu, 20 Nov 2025 04:57:14 +0000
Message-ID: <462748.rc2544333972@nixpkgs.nixlore.dev>
In-Reply-To: <462748.patch.0aa056fdbee6@nixpkgs.nixlore.dev>
References: <462748@nixpkgs.nixlore.dev> <462748.patch.0aa056fdbee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462748#discussion_r2544333972
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harmonoid/package.nix b/pkgs/by-name/ha/harmonoid/package.nix
> @@ -28,7 +28,7 @@ let
>        or (throw "${stdenv.hostPlatform.system} is an unsupported platform");
>    hash =
>      rec {
> -      x86_64-linux = "sha256-GTF9KrcTolCc1w/WT0flwlBCBitskFPaJuNUdxCW9gs=";
> +      x86_64-linux = "sha256-cpViCkqe+sR7ocWHhm1n9bUJm+VbZ/ovh+Cd27ZP1eM=";

hash for x86_64-linux might be incorrect and the hash for x86_64-darwin needs to be updated
