From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Tue, 29 Jul 2025 08:51:14 +0000
Message-ID: <429189.rc2239036009@nixpkgs.nixlore.dev>
In-Reply-To: <429189.rc2238902173@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.rc2238902173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2239036009
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-os.nix b/nixos/tests/nixos-test-driver/multi-os.nix
> @@ -0,0 +1,79 @@
> +{ lib, hostPkgs, ... }:
> +
> +let
> +
> +  nixThePlanet = builtins.getFlake "github:MatthewCroughan/NixThePlanet/c9d159dc2e0049e7b250a767a3a01def52c3412b";
> +
> +   # no specific commit in particular
> +  nix-darwin = builtins.getFlake "github:nix-darwin/nix-darwin/e04a388232d9a6ba56967ce5b53a8a6f713cdfcf";

Yes, I was thinking to move things when it works, and the refactoring is done.
Refactoring will be important, because when the code is split out, it will need a reasonably clean interface to attach to.
