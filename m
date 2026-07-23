From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: 1.10.0 -> 2.0.1
Date: Thu, 23 Jul 2026 12:46:13 +0000
Message-ID: <543807.rc3638168207@nixpkgs.nixlore.dev>
In-Reply-To: <543807.patch.c99419b3ff82@nixpkgs.nixlore.dev>
References: <543807@nixpkgs.nixlore.dev> <543807.patch.c99419b3ff82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543807#discussion_r3638168207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
> @@ -51,21 +58,20 @@ buildPythonPackage rec {
> [...]
> +    "test_mount_table_parses_only_matching_lines"
>    ];
>  
>    disabledTestPaths = [
> -    # incompatible with pytest7
> -    # https://github.com/tomerfiliba/plumbum/issues/594
> -    "tests/test_remote.py"
> +    # needs ssh

as in the ssh extra?
