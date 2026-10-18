From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Sun, 18 Oct 2026 04:16:38 +0000
Message-ID: <519313.rc4305691977@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc3325834752@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc3325834752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4305691977
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -8,23 +6,26 @@ nvidia_x11: sha256:
>    zlib,
>    glibc,
>    versionCheckHook,
> +  nvidia_x11,

The parameter stayed: it is what restricts each tool's `meta.platforms` to the platforms its driver supports.
