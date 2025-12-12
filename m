From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Fri, 12 Dec 2025 02:39:17 +0000
Message-ID: <465130.rc2612687662@nixpkgs.nixlore.dev>
In-Reply-To: <465130.rc2609316873@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.rc2609316873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2612687662
X-GitHub-Login: ryneeverett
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

Yes, there are tests of the docs build. Those tests aren't at all helpful as a diagnostic for nixpkgs but to me it seems a little cleaner to include the dependencies than to disable them since they're already packaged.
