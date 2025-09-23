From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Tue, 23 Sep 2025 21:22:35 +0000
Message-ID: <439559.rc2373487794@nixpkgs.nixlore.dev>
In-Reply-To: <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2373487794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      terminal = true;
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    installBin "BeamMP-Launcher"
> +    copyDesktopItems

That goes to nativeBuildInputs
