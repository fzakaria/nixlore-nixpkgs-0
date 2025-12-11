From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Thu, 11 Dec 2025 06:16:42 +0000
Message-ID: <465130.rc2609316873@nixpkgs.nixlore.dev>
In-Reply-To: <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.patch.ad6e7926d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2609316873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -1,68 +1,122 @@
> [...]
> +    pytestCheckHook
> +    docutils
> +    pytest-subtests
> +    responses
> +    ruff
> +    sphinx
> +    sphinx-click
> +    sphinx-inline-tabs

These are required for tests?
