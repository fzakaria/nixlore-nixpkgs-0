From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forth-lsp: init at 0.4.1-unstable-2025-12-18
Date: Thu, 01 Jan 2026 00:50:02 +0000
Message-ID: <475744.rc2656013988@nixpkgs.nixlore.dev>
In-Reply-To: <475744.patch.e384c7c3c1cf@nixpkgs.nixlore.dev>
References: <475744@nixpkgs.nixlore.dev> <475744.patch.e384c7c3c1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475744#discussion_r2656013988
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forth-lsp/package.nix b/pkgs/by-name/fo/forth-lsp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "AlexanderBrevig";
> +    repo = "forth-lsp";
> +    rev = "22988d65b80f5b57e4157c9bf3fb3e9c0dafb3aa";
> +    hash = "sha256-hj0fsUdP67/XPzxce44kdl8dKi8XYU++qjo7z0MX4Xs=";
> +  };
> +
> +  cargoHash = "sha256-lvQIzRNpO0MugybUBjaFr2gYtsk5o7H9+jBId86ZEgU=";
> +

```suggestion

passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };


```
