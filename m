From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-modernclock: init at 0.2.0-unstable-2024-03-07
Date: Mon, 31 Aug 2026 14:26:00 +0000
Message-ID: <556913.rc3895347582@nixpkgs.nixlore.dev>
In-Reply-To: <556913.patch.70ce253fb8a3@nixpkgs.nixlore.dev>
References: <556913@nixpkgs.nixlore.dev> <556913.patch.70ce253fb8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556913#discussion_r3895347582
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kde-modernclock/package.nix b/pkgs/by-name/kd/kde-modernclock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    kdePackages.kpackage
> +    kdePackages.libplasma
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    export QT_PLUGIN_PATH="${kdePackages.libplasma}/lib/qt-6/plugins:${kdePackages.kpackage}/lib/qt-6/plugins:$QT_PLUGIN_PATH"

This should not be necessary?
