From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add boot and storage detection
Date: Fri, 24 Oct 2025 07:17:56 +0000
Message-ID: <454847.rc2459123050@nixpkgs.nixlore.dev>
In-Reply-To: <454847.rc2454828777@nixpkgs.nixlore.dev>
References: <454847@nixpkgs.nixlore.dev> <454847.rc2454828777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454847#discussion_r2459123050
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/disk.nix b/nixos/modules/hardware/facter/disk.nix
> @@ -0,0 +1,28 @@
> +{ lib, config, ... }:
> +let
> +  facterLib = import ./lib.nix lib;

imports yes, the function call that follows probably not. There is maybe some room for improvment and I was planning on evaluating what from our lib can go into nixos's lib. However I think this is a discussion that I want to have with the lib maintainers afterwards once the code is in, and it's more clear how to others how these functions are used.
