From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ast-grep-py: init at 0.39.1
Date: Fri, 01 Aug 2025 03:44:36 +0000
Message-ID: <429708.rc2246833552@nixpkgs.nixlore.dev>
In-Reply-To: <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
References: <429708@nixpkgs.nixlore.dev> <429708.patch.58ca74af3549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429708#discussion_r2246833552
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ast-grep-py/default.nix b/pkgs/development/python-modules/ast-grep-py/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchFromGitHub,
> +  pytestCheckHook,
> +  nix-update-script,
> +}:
> +let
> +  finalAttrs = {
> +    pname = "ast-grep-py";
> +    version = "0.39.2";

You can `inherit (ast-grep) version src cargoDeps`
