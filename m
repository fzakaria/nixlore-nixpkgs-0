From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.dslogic: init
Date: Mon, 20 Oct 2025 14:04:57 +0000
Message-ID: <453877.rc2445125827@nixpkgs.nixlore.dev>
In-Reply-To: <453877.patch.aaa96a0d247d@nixpkgs.nixlore.dev>
References: <453877@nixpkgs.nixlore.dev> <453877.patch.aaa96a0d247d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453877#discussion_r2445125827
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/dslogic.nix b/nixos/modules/hardware/dslogic.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.hardware.dslogic;
> +in
> +
> +{
> +  options.hardware.dslogic.enable = lib.mkEnableOption "udev rules and software for Dream DreamSourceLab DSLogic devices";

Corrected 'Dream DreamSourceLab' to 'DreamSourceLab' - removed redundant 'Dream' prefix.
```suggestion
  options.hardware.dslogic.enable = lib.mkEnableOption "udev rules and software for DreamSourceLab DSLogic devices";
```
