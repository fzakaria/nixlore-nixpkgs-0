From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evtest-qt: 0.2.0-unstable-2023-09-13 -> 0.3.0
Date: Sat, 22 Aug 2026 14:45:00 +0000
Message-ID: <554551.rc3836276252@nixpkgs.nixlore.dev>
In-Reply-To: <554551.patch.94fed52e1884@nixpkgs.nixlore.dev>
References: <554551@nixpkgs.nixlore.dev> <554551.patch.94fed52e1884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554551#discussion_r3836276252
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evtest-qt/package.nix b/pkgs/by-name/ev/evtest-qt/package.nix
> @@ -6,45 +6,40 @@
> [...]
> -    })
> -  ];
> -
>    nativeBuildInputs = [
>      cmake
>      libsForQt5.wrapQtAppsHook
> +    pkg-config
> +    libevdev

Move `libevdev` to `buildInputs`. And consider enabling `strictDeps = true;`.
