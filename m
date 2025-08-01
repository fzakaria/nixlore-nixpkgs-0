From: "Voxi0" <Voxi0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 03:08:35 +0000
Message-ID: <429989.rc2246787498@nixpkgs.nixlore.dev>
In-Reply-To: <429989.rc2246769639@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.rc2246769639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2246787498
X-GitHub-Login: Voxi0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  # Build toolchain and dependencies
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    wayland
> +    wayland-protocols
> +    wayland-scanner

Afaik `nativeBuildInputs` is for stuff required to build the project e.g. `pkg-config` and `buildInputs` for any libraries the project depends on e.g. `wayland`.

I'll add `strictDeps = true;` later when I'm free.
