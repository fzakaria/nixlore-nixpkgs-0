From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Sun, 15 Feb 2026 13:46:52 +0000
Message-ID: <488333.rc2809317263@nixpkgs.nixlore.dev>
In-Reply-To: <488333.rc2803943743@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.rc2803943743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2809317263
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +  python3Packages,
> +  gitUpdater,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {

Mb then just stick to `python3Packages`. This must not work for packages under `pkgs/by-name`...
