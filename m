From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 15:25:18 +0000
Message-ID: <478796.rc4601699075@nixpkgs.nixlore.dev>
In-Reply-To: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev> <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#discussion_r4601699075
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -20,16 +20,6 @@ let
>    #
>    # For more information, see the discussion at
>    # https://github.com/NixOS/nixpkgs/pull/432091/files/bd13421b2b70f3f125061018c800439ef2d43e8d#r2264073113
> -  sintel.meta = {

The comment above asks not to remove this. Is there any way to ignore the check here?
