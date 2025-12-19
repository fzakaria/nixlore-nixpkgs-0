From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsnow: init at 0-unstable-2025-12-01
Date: Fri, 19 Dec 2025 02:49:54 +0000
Message-ID: <471999.rc2633394517@nixpkgs.nixlore.dev>
In-Reply-To: <471999.rc2633384382@nixpkgs.nixlore.dev>
References: <471999@nixpkgs.nixlore.dev> <471999.rc2633384382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471999#discussion_r2633394517
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsnow/package.nix b/pkgs/by-name/zs/zsnow/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    zig.hook
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    wayland
> +    wayland-scanner

that's true, thanks
