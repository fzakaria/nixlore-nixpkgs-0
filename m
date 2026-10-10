From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sat, 10 Oct 2026 12:47:20 +0000
Message-ID: <571418.rc4237657304@nixpkgs.nixlore.dev>
In-Reply-To: <571418.rc4237569543@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.rc4237569543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4237657304
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +      ];
> +    })
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/share/icons
> +    cp -R assets/app-icon/hicolor $out/share/icons/
> +  '';

For the most part, non-dev documentation isn’t super important to install since it’s difficult to discover. (Also `install -d` just creates a directory)
