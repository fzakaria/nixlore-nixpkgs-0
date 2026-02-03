From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 03 Feb 2026 13:43:38 +0000
Message-ID: <452275.rc2759162146@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.0043de8d5a70@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.0043de8d5a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2759162146
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -74,6 +75,14 @@ lib.mapAttrs' (
> [...]
> +            codeberg =
> +              args:
> +              fetchFromGitea (
> +                args
> +                // {
> +                  domain = "codeberg.org";
> +                }
> +              );

`fetchFromCodeberg` is now available.
