From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 17:17:08 +0000
Message-ID: <469822.rc2611414979@nixpkgs.nixlore.dev>
In-Reply-To: <469822.rc2609386105@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.rc2609386105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2611414979
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  python3,
> +  makeWrapper,
> +}: stdenv.mkDerivation (final: {
> +  pname = "pyroveil";
> +  version = "e7d5a7fe3bfd6313509ad6d4cc5d7685c7b2098a";

Sorry, added this by mistake
