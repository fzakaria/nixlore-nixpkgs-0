From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 05 Feb 2026 14:48:08 +0000
Message-ID: <452275.rc2769563575@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2759162146@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2759162146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2769563575
X-GitHub-Login: aciceri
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

Glad to hear that, using it now.
