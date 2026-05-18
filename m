From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Mon, 18 May 2026 15:10:36 +0000
Message-ID: <520140.rc3259968621@nixpkgs.nixlore.dev>
In-Reply-To: <520140.rc3259786634@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev> <520140.rc3259786634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#discussion_r3259968621
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8127/default.nix b/pkgs/os-specific/linux/r8127/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase =
> +    let
> +      modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/realtek/r8127";
> +    in
> +    ''
> +      runHook preInstall
> +
> +      install -Dm0644 r8127.ko ${modDestDir}/r8127.ko

And my team thinks I'm a hardcore nitpicker... jokes aside, thank you so far for the suggestions, I appreciate them.
