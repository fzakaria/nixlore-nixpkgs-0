From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ron-lsp: init at 0.1.1
Date: Tue, 16 Dec 2025 15:39:23 +0000
Message-ID: <471146.rc2623799158@nixpkgs.nixlore.dev>
In-Reply-To: <471146.rc2623301277@nixpkgs.nixlore.dev>
References: <471146@nixpkgs.nixlore.dev> <471146.rc2623301277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471146#discussion_r2623799158
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "ron-lsp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-c+cJrXINuoK+NR1rMSrOeZqZzrEcg/brSTKSTu5mNr4=";
> +  };
> +
> +  cargoHash = "sha256-eEoxgnfc9s59b0SNozEIj/1wHv+OWDmd4bniBbGsgSQ=";
> +
> +  doInstallCheck = true;

I'll drop it. I was carrying over a `--version` check from another package definition, but will need https://github.com/jasonjmcghee/ron-lsp/pull/12 to get in first
