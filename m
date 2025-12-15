From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ron-lsp: init at 0.1.1
Date: Mon, 15 Dec 2025 17:07:43 +0000
Message-ID: <471068.rc2620196129@nixpkgs.nixlore.dev>
In-Reply-To: <471068.r3579273049@nixpkgs.nixlore.dev>
References: <471068@nixpkgs.nixlore.dev> <471068.r3579273049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471068#discussion_r2620196129
X-GitHub-Login: aciceri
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

This comment doesn't add anything, I would remove it.
