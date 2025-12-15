From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ron-lsp: init at 0.1.1
Date: Mon, 15 Dec 2025 19:44:24 +0000
Message-ID: <471068.rc2620620554@nixpkgs.nixlore.dev>
In-Reply-To: <471068.rc2620196129@nixpkgs.nixlore.dev>
References: <471068@nixpkgs.nixlore.dev> <471068.rc2620196129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471068#discussion_r2620620554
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

Yeah I meant that it's quite obvious that the repo is that one! Good comments should explain why you do things, or if descriptive, they should explain non-obvious things.
