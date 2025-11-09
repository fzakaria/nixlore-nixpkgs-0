From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 17:00:22 +0000
Message-ID: <459340.rc2508178702@nixpkgs.nixlore.dev>
In-Reply-To: <459340.rc2508140299@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.rc2508140299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2508178702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -42,9 +42,9 @@ buildPythonPackage rec {
>    dependencies = [
>      docstring-to-markdown
>      jedi
> -    lsprotocol
> +    lsprotocol_2025

Hmm I wonder how come the absence of `cattrs` didn't produce any build failure. It is fixed now anyway.
