From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.2 -> 0.3
Date: Wed, 03 Sep 2025 07:02:22 +0000
Message-ID: <430623.rc2317968623@nixpkgs.nixlore.dev>
In-Reply-To: <430623.patch.9e72d5556bd1@nixpkgs.nixlore.dev>
References: <430623@nixpkgs.nixlore.dev> <430623.patch.9e72d5556bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430623#discussion_r2317968623
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -57,6 +75,10 @@ rustPlatform.buildRustPackage rec {
>      # TODO: support more systems
>      # To do so, we need to map systems to the format openvr expects.
>      # i.e. x86_64-linux -> linux64, aarch64-linux -> linuxarm64

Nit: leftover comment
