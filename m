From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Wed, 03 Jun 2026 17:07:41 +0000
Message-ID: <527401.rc3350464201@nixpkgs.nixlore.dev>
In-Reply-To: <527401.rc3346094270@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.rc3346094270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3350464201
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    '';
> +    homepage = "https://github.com/0bCdian/Waypaper-Engine";
> +    license = lib.licenses.gpl3Plus;
> +    changelog = "https://github.com/0bCdian/Waypaper-Engine/releases/tag/v${version}";
> +    maintainers = [ lib.maintainers.zainkergaye ];
> +    platforms = [
> +      "x86_64-linux"
> +    ];

It's not mentioned anywhere that it supports other platforms, the [linked](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=waypaper-engine) AUR package only mentions x86_64 aswell.
