From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dependi-lsp: init at 1.6.1
Date: Thu, 26 Mar 2026 15:50:45 +0000
Message-ID: <503698.rc2995966918@nixpkgs.nixlore.dev>
In-Reply-To: <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
References: <503698@nixpkgs.nixlore.dev> <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503698#discussion_r2995966918
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependi-lsp/package.nix b/pkgs/by-name/de/dependi-lsp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  cargoRoot = "dependi-lsp";
> +  buildAndTestSubdir = "dependi-lsp";
> +  cargoHash = "sha256-G1CdEZwDb75UHOflUJvyynyF31Nhl5kVHsxNZCarAPA=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];

```suggestion
```
