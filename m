From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: init at 1.9.7.3
Date: Thu, 15 Jan 2026 19:40:53 +0000
Message-ID: <479203.rc2695711533@nixpkgs.nixlore.dev>
In-Reply-To: <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
References: <479203@nixpkgs.nixlore.dev> <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479203#discussion_r2695711533
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libsForQt5.qt5.qtbase.out
> +    libsForQt5.qt5.qtmultimedia.out
> +    qt5.qtbase
> +    libusb-compat-0_1.out
> +    libusb1.out
> +    libz.out
> +    portaudio.out
> +  ];

Are the `.out` and `.lib` suffixes really necessary for all dependencies here? It builds fine without them for me, so I would just get rid of them.
