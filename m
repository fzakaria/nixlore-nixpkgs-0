From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8126: init at 10.016.00
Date: Mon, 15 Sep 2025 14:22:50 +0000
Message-ID: <443168.rc2349184086@nixpkgs.nixlore.dev>
In-Reply-To: <443168.patch.3e35732909ac@nixpkgs.nixlore.dev>
References: <443168@nixpkgs.nixlore.dev> <443168.patch.3e35732909ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443168#discussion_r2349184086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8126/default.nix b/pkgs/os-specific/linux/r8126/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  makeFlags = kernelModuleMakeFlags ++ [
> +    "BASEDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> +  ];
> +
> +  buildFlags = [ "modules" ];
> +
> +  installPhase = ''

add pre/postInstall,
