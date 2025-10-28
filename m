From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.dslogic: init
Date: Tue, 28 Oct 2025 23:29:12 +0000
Message-ID: <453877.rc2471338830@nixpkgs.nixlore.dev>
In-Reply-To: <453877.patch.aaa96a0d247d@nixpkgs.nixlore.dev>
References: <453877@nixpkgs.nixlore.dev> <453877.patch.aaa96a0d247d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453877#discussion_r2471338830
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/dslogic.nix b/nixos/modules/hardware/dslogic.nix
> @@ -0,0 +1,24 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.hardware.dslogic;
> +in
> +
> +{
> +  options.hardware.dslogic.enable = lib.mkEnableOption "udev rules DreamSourceLab DSLogic devices";

```suggestion
  options.hardware.dslogic.enable = lib.mkEnableOption "Whether to enable udev rules for DreamSourceLab DSLogic devices";
```
