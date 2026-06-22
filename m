From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-yaml: init at 1.8.0
Date: Mon, 22 Jun 2026 11:56:56 +0000
Message-ID: <534224.rc3451987258@nixpkgs.nixlore.dev>
In-Reply-To: <534224.rc3451979609@nixpkgs.nixlore.dev>
References: <534224@nixpkgs.nixlore.dev> <534224.rc3451979609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534224#discussion_r3451987258
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # test dependencies
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pydantic-yaml";
> +  version = "1.8.0";

Upstream didn't create a GitHub release, but the [`v1.8.0`](https://github.com/NowanIlfideme/pydantic-yaml/tree/v1.8.0) *tag* exists
