From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bencoding: init at 0.2.6, python3Packages.kapowarr: init at 1.2.0-unstable-2026-01-04, nixos/kapowarr: init service
Date: Wed, 07 Jan 2026 18:33:22 +0000
Message-ID: <476994.rc2669644976@nixpkgs.nixlore.dev>
In-Reply-To: <476994.patch.af5bd8d405b7@nixpkgs.nixlore.dev>
References: <476994@nixpkgs.nixlore.dev> <476994.patch.af5bd8d405b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476994#discussion_r2669644976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapowarr/package.nix b/pkgs/by-name/ka/kapowarr/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    cryptography
> +    bencoding
> +    aiohttp
> +    flask-socketio
> +    websocket-client
> +  ];
> +
> +  # Since there's no setup.py, we need to manually install the package

Or could we do a minimal setup.py file?
