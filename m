From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add boot and storage detection
Date: Thu, 23 Oct 2025 11:38:40 +0000
Message-ID: <454847.rc2454828777@nixpkgs.nixlore.dev>
In-Reply-To: <454847.patch.cb883c36e3ee@nixpkgs.nixlore.dev>
References: <454847@nixpkgs.nixlore.dev> <454847.patch.cb883c36e3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454847#discussion_r2454828777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/disk.nix b/nixos/modules/hardware/facter/disk.nix
> @@ -0,0 +1,28 @@
> +{ lib, config, ... }:
> +let
> +  facterLib = import ./lib.nix lib;

Nix caches if we import the lib multiple times, right?
