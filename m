From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sun, 12 Apr 2026 10:14:53 +0000
Message-ID: <498612.rc3069314793@nixpkgs.nixlore.dev>
In-Reply-To: <498612.r4094904866@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.r4094904866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3069314793
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -430,6 +430,7 @@ in
>          nvidia_x11_legacy390 = nvidiaPackages.legacy_390;
>          nvidia_x11_legacy470 = nvidiaPackages.legacy_470;
>          nvidia_x11_legacy535 = nvidiaPackages.legacy_535;
> +        nvidia_x11_legacy580 = nvidiaPackages.legacy_580;

Lets leave this change to a dedicated PR (https://github.com/NixOS/nixpkgs/pull/505263), since it also isn't comprehensive and not also adding aliases for `new_Feature` and `bleeding_edge`.

Personally I'd rather try to deprecate these aliases and have everything to through `nvidiaPackages`.
