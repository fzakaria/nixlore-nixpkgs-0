From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WiP: Add support for 4th gen NVSwitch
Date: Mon, 05 Oct 2026 09:30:42 +0000
Message-ID: <569456.rc4182533253@nixpkgs.nixlore.dev>
In-Reply-To: <569456.rc4167791367@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev> <569456.rc4167791367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456#discussion_r4182533253
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -85,6 +88,196 @@ in
> [...]
> +        <https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide/>
> +        Chapters: "Systems Using Fourth Generation NVSwitches" and
> +        "Getting Started with NVLink Subnet Manager".
> +      '';
> +
> +      datacenter.nvswitch.settings = lib.mkOption {
> +        type = nvlsmSettingsFormat.type;
> +        default = {

Yeah, much better. I'm reading the default from the nvidia package now and use the nixos option merely for merging overrides.
