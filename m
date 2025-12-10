From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlax: init v2.2.0
Date: Wed, 10 Dec 2025 03:44:43 +0000
Message-ID: <469488.rc2605077578@nixpkgs.nixlore.dev>
In-Reply-To: <469488.patch.04ea1f55ed96@nixpkgs.nixlore.dev>
References: <469488@nixpkgs.nixlore.dev> <469488.patch.04ea1f55ed96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469488#discussion_r2605077578
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      - Dynamic layer management via IPC (add, remove, modify layers at runtime)
> +      - Lightweight native client using compositor-specific protocols
> +      - Seamless animation interrupts and chaining
> +    '';
> +    homepage = "https://github.com/sandwichfarm/hyprlax";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "hyprlax";

new package must have maintainers
