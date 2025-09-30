From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 15:37:36 +0000
Message-ID: <447482.rc2392055690@nixpkgs.nixlore.dev>
In-Reply-To: <447482.rc2391814415@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev> <447482.rc2391814415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482#discussion_r2392055690
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    wayland
> +    wayland-protocols
> +    wayland-scanner

forgot one thing: since it's used here as an executable, it belongs to `nativeBuildInputs` instead of here
