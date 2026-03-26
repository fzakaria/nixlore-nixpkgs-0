From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dependi-lsp: init at 1.6.1
Date: Thu, 26 Mar 2026 15:53:40 +0000
Message-ID: <503698.rc2995985290@nixpkgs.nixlore.dev>
In-Reply-To: <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
References: <503698@nixpkgs.nixlore.dev> <503698.patch.db8213dc1b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503698#discussion_r2995985290
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependi-lsp/package.nix b/pkgs/by-name/de/dependi-lsp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "dependi-lsp"
> +  ];
> +
> +  # Integration tests require network access.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Language Server Protocol (LSP) backend for the Dependi extension in Zed Editor, providing dependency update and vulnerability diagnostics.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
