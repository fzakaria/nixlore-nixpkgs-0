From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 09:00:54 +0000
Message-ID: <469822.rc2609746156@nixpkgs.nixlore.dev>
In-Reply-To: <469822.rc2609386105@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.rc2609386105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2609746156
X-GitHub-Login: GaetanLepage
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

In this case, as there are no tags, `version` should be `0-unstable-2025-11-17` (the date of the last commit) and, `src` should have `rev = "e1f547372cf1b9d14da56621716d2137088d0061"`.
