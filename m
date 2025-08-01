From: "Voxi0" <Voxi0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 13:22:22 +0000
Message-ID: <429989.rc2247982364@nixpkgs.nixlore.dev>
In-Reply-To: <429989.rc2246769639@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.rc2246769639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2247982364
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

Alright I put `wayland-scanner` in `nativeBuildInputs` since it's an executable required to build the project. `wayland` and `wayland-protocols` are just libraries so I'll leave them in `buildInputs`.
