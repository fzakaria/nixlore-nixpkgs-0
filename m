From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Thu, 21 Aug 2025 22:04:16 +0000
Message-ID: <426803.rc2292231979@nixpkgs.nixlore.dev>
In-Reply-To: <426803.patch.1fa644d711e1@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev> <426803.patch.1fa644d711e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#discussion_r2292231979
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +    libsecret
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 flatpak/io.github.friesi23.mhabit.desktop --target-directory=$out/share/applications
> +    install --mode 644 assets/logo/icon.svg --target-directory=$out/share/applications

icon name shoud be `io.github.friesi23.mhabit` because io.github.friesi23.mhabit.desktop
target-directory shoudle be `$out/share/icons/hicolor/scalable`
