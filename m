From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-metal: 0.59.1 -> 0.62.2
Date: Sat, 20 Sep 2025 19:38:37 +0000
Message-ID: <444735.rc2365778281@nixpkgs.nixlore.dev>
In-Reply-To: <444735.rc2365777170@nixpkgs.nixlore.dev>
References: <444735@nixpkgs.nixlore.dev> <444735.rc2365777170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444735#discussion_r2365778281
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
> @@ -31,12 +32,12 @@ runCommand "sfpi-${version}"
> [...]
> +          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_aarch64.txz";
> +          hash = "sha256-3DQrQewrKnbWNCBw3r7lkwylpKZnouLRG/QXcB6OhDU=";
>          };
>          x86_64-linux = fetchurl {
> -          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi-x86_64_Linux.txz";
> -          hash = "sha256-hZvet4ErN1nNScjuU6YW7XEjvV9sR6xvb1IJjgMcXlg=";
> +          url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_x86_64.txz";
> +          hash = lib.fakeHash;

Fixed
