From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ron-lsp: init at 0.1.1
Date: Tue, 16 Dec 2025 17:09:26 +0000
Message-ID: <471146.rc2624087027@nixpkgs.nixlore.dev>
In-Reply-To: <471146.rc2623984573@nixpkgs.nixlore.dev>
References: <471146@nixpkgs.nixlore.dev> <471146.rc2623984573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471146#discussion_r2624087027
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoHash = "sha256-eEoxgnfc9s59b0SNozEIj/1wHv+OWDmd4bniBbGsgSQ=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "RON, Rusty Object Notation, Language Server";
> +    longDescription = "An LSP and CLI for RON files that provides autocomplete, diagnostics, go to definition, code actions, and hover support based on Rust type annotations";

Applied
