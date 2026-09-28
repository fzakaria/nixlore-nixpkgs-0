From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:07:41 +0000
Message-ID: <505237.rc4121942317@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4121942317
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-gui/package.nix b/pkgs/by-name/gz/gz-gui/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      cmake
> +      pkg-config
> +      qt6.wrapQtAppsHook
> +      protobuf
> +    ];
> +
> +    # Nix sets CMAKE_INSTALL_LIBDIR to an absolute store path, which produces
> +    # broken doubled paths in getPluginInstallDir().  Force it to be relative.

(Not Blocking) Do we need to explain features of the nixpkgs lib in here?
