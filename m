From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Fri, 15 May 2026 16:28:02 +0000
Message-ID: <520140.rc3249569828@nixpkgs.nixlore.dev>
In-Reply-To: <520140.rc3249284978@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev> <520140.rc3249284978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#discussion_r3249569828
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8127/default.nix b/pkgs/os-specific/linux/r8127/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  makeFlags = kernelModuleMakeFlags;
> +
> +  enableParallelBuilding = true;
> +
> +  buildFlags = [ "modules" ];
> +
> +  installPhase = ''

Suggestion applied, thank you.
