From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uqbar: disable failing tests
Date: Fri, 13 Mar 2026 17:54:14 +0000
Message-ID: <499403.rc2932886945@nixpkgs.nixlore.dev>
In-Reply-To: <499403.rc2932711571@nixpkgs.nixlore.dev>
References: <499403@nixpkgs.nixlore.dev> <499403.rc2932711571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499403#discussion_r2932886945
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -57,6 +57,9 @@ buildPythonPackage (finalAttrs: {
>      # assert not ["\x1b[91mWARNING: dot command 'dot' cannot be run (needed for
>      # graphviz output), check the graphviz_dot setting\x1b[39;49;00m"]
>      "test_sphinx_style_latex"
> +    # Fails with line wrapping differences
> +    "SummarizingRootDocumenter"

Sorry, but now `python3Packages.uqbar` doesn't build anymore because you disabled a different test 🫣: https://github.com/NixOS/nixpkgs/compare/834ea6632db30f83227ef3a7b70486c5f70ff14f..9e3cd8c06a95d37cdbf0809c0cf47b81b9fbc15b
