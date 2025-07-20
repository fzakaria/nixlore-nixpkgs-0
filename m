From: "x-zvf" <x-zvf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icecream-sundae: init at v1.1.0
Date: Sun, 20 Jul 2025 16:02:32 +0000
Message-ID: <426953.rc2217871678@nixpkgs.nixlore.dev>
In-Reply-To: <426953.rc2217863268@nixpkgs.nixlore.dev>
References: <426953@nixpkgs.nixlore.dev> <426953.rc2217863268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426953#discussion_r2217871678
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icecream-sundae/package.nix b/pkgs/by-name/ic/icecream-sundae/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    zstd
> +  ];
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    cmake

Fair, I have no idea why I left it there. Same with the meson. I had this branch sitting around for over a month and just now decided to commit it, after the upstream release had been made
