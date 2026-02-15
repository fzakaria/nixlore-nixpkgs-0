From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (H-J)
Date: Sun, 15 Feb 2026 20:10:27 +0000
Message-ID: <490081.rc2809897650@nixpkgs.nixlore.dev>
In-Reply-To: <490081.patch.10f8e3c626a2@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev> <490081.patch.10f8e3c626a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081#discussion_r2809897650
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripe-atlas-tools/package.nix b/pkgs/by-name/ri/ripe-atlas-tools/package.nix
> @@ -85,7 +85,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      "tests/test_docs.py"
>    ];
>  
> -  HOME = "$TMPDIR"; # for cache generation.
> +  env.HOME = "$TMPDIR"; # for cache generation.

Same here.
