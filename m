From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback-x11: init at 0-unstable-2025-07-20
Date: Sun, 20 Jul 2025 13:37:40 +0000
Message-ID: <426859.rc2217812561@nixpkgs.nixlore.dev>
In-Reply-To: <426859.rc2217803095@nixpkgs.nixlore.dev>
References: <426859@nixpkgs.nixlore.dev> <426859.rc2217803095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426859#discussion_r2217812561
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayback-x11/package.nix b/pkgs/by-name/wa/wayback-x11/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libxkbcommon
> +    pixman
> +    wayland
> +    wayland-protocols
> +    wayland-scanner

Nice catch, LGTM - I'll fix it
