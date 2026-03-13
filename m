From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uqbar: disable failing tests
Date: Fri, 13 Mar 2026 18:41:30 +0000
Message-ID: <499403.rc2933132925@nixpkgs.nixlore.dev>
In-Reply-To: <499403.rc2932711571@nixpkgs.nixlore.dev>
References: <499403@nixpkgs.nixlore.dev> <499403.rc2932711571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499403#discussion_r2933132925
X-GitHub-Login: sarahec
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

I'd point fingers at the minimal AI embedded in my editor, but it's my fault for not test-building after a "trivial" change. Fixed. 

I swear, AI is even worse than autocorrect.
