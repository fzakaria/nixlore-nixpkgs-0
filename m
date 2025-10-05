From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Sun, 05 Oct 2025 11:43:42 +0000
Message-ID: <439559.rc2404443277@nixpkgs.nixlore.dev>
In-Reply-To: <439559.rc2373487794@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.rc2373487794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2404443277
X-GitHub-Login: Andy3153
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

@SuperSandro2000 What do you mean more exactly? `copyDesktopItems` *is* in `nativeBuildInputs`. How can I put the `installPhase` in `nativeBuildInputs`?
