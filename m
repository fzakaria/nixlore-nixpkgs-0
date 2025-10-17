From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable CDEV and NOIOMMU for VFIO
Date: Fri, 17 Oct 2025 15:00:04 +0000
Message-ID: <452951.rc2440313192@nixpkgs.nixlore.dev>
In-Reply-To: <452951.rc2440303967@nixpkgs.nixlore.dev>
References: <452951@nixpkgs.nixlore.dev> <452951.rc2440303967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452951#discussion_r2440313192
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -988,6 +988,11 @@ let
>  
>        # Enable device detection on virtio-mmio hypervisors
>        VIRTIO_MMIO_CMDLINE_DEVICES = yes;
> +
> +      # Enable CDEV and NOIOMMU support for VFIO, which is useful for
> +      # passthrough.
> +      VFIO_DEVICE_CDEV = yes;

Sounds like the future!
