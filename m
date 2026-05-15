From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Fri, 15 May 2026 23:46:14 +0000
Message-ID: <520140.rc3251539507@nixpkgs.nixlore.dev>
In-Reply-To: <520140.rc3250786550@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev> <520140.rc3250786550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#discussion_r3251539507
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8127/default.nix b/pkgs/os-specific/linux/r8127/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  buildFlags = [ "modules" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek
> +    cp r8127.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek/

Done!
