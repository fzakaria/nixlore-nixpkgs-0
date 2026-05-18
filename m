From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Mon, 18 May 2026 15:49:17 +0000
Message-ID: <520140.rc3260234442@nixpkgs.nixlore.dev>
In-Reply-To: <520140.rc3259786634@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev> <520140.rc3259786634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#discussion_r3260234442
X-GitHub-Login: drupol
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

Ahaha I'll take this as a compliment :D

Anyway, those comments are optionals, nice-to-have, but not required to have the PR merged until a decision is taken regarding the rest.
