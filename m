From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualbox: move to pkgs/by-name/vi/virtualbox/kernel.nix and fix override
Date: Sun, 29 Nov 2026 15:18:50 +0000
Message-ID: <594659.rc4731956621@nixpkgs.nixlore.dev>
In-Reply-To: <594659.patch.3b02d3c9f6c0@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev> <594659.patch.3b02d3c9f6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659#discussion_r4731956621
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -527,7 +527,7 @@ in
>  
>          virtio_vmmci = callPackage ../os-specific/linux/virtio_vmmci { };
>  
> -        virtualbox = callPackage ../os-specific/linux/virtualbox { };
> +        virtualbox = callPackage ../by-name/vi/virtualbox/kernel.nix { };

What's the purpose of this???
