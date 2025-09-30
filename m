From: "oncaged" <oncaged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 15:40:27 +0000
Message-ID: <447482.rc2392067832@nixpkgs.nixlore.dev>
In-Reply-To: <447482.rc2391814415@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev> <447482.rc2391814415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482#discussion_r2392067832
X-GitHub-Login: oncaged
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

Ah alright, thank you. I'll fix that now.
