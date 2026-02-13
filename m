From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Fri, 13 Feb 2026 12:22:20 +0000
Message-ID: <488333.rc2803943743@nixpkgs.nixlore.dev>
In-Reply-To: <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2803943743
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

```suggestion
buildPythonApplication (finalAttrs: {
```
