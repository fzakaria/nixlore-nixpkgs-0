From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-lsp: init at 0.4.2
Date: Thu, 11 Sep 2025 16:28:29 +0000
Message-ID: <442055.rc2341693772@nixpkgs.nixlore.dev>
In-Reply-To: <442055.patch.4a09f3a1f581@nixpkgs.nixlore.dev>
References: <442055@nixpkgs.nixlore.dev> <442055.patch.4a09f3a1f581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442055#discussion_r2341693772
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +      "x86_64-windows"
> +    ];
> +    maintainers = with lib.maintainers; [ ];

you can't leave `meta.maintainers` empty on start, you must add yourself (most preferably) and/or other willing folks (optionally)
