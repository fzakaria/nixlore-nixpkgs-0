From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ron-lsp: init at 0.1.1
Date: Mon, 15 Dec 2025 21:14:52 +0000
Message-ID: <471068.rc2620870897@nixpkgs.nixlore.dev>
In-Reply-To: <471068.rc2620196129@nixpkgs.nixlore.dev>
References: <471068@nixpkgs.nixlore.dev> <471068.rc2620196129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471068#discussion_r2620870897
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ron-lsp";
> +  version = "0.1.1";
> +
> +  # https://github.com/jasonjmcghee/ron-lsp

I agree that comments that explain why things are done or explain non-trivial things are good to have around, but I don't think they are the only useful kinds of comments.

Having good links between the codebase and tools (repo, issue tracker, release status, or whatever is relevant) is really nice. Even if an LSP could come up with the link for some of those tools, having there in plain text keeps tools easily reachable and discoverable to whoever stumps into the codebase.
