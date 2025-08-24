From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tests: Use autoFormat
Date: Sun, 24 Aug 2025 18:58:28 +0000
Message-ID: <434312.rc2296771063@nixpkgs.nixlore.dev>
In-Reply-To: <434312.patch.ec44a39a389c@nixpkgs.nixlore.dev>
References: <434312@nixpkgs.nixlore.dev> <434312.patch.ec44a39a389c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434312#discussion_r2296771063
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -20,47 +20,34 @@ let
> [...]
> -        };
> -
> -        deviceExtraOpts = mkOption {
> -          type = types.attrsOf types.str;
> -          default = { };
> -          description = "Extra options passed to device flag.";
> -        };
> +  driveOptions = {

Should continue to define `options.*` and be imported.
