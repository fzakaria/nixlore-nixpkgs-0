From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tkinter: fix build for python 3.10 and 3.11, enable tests
Date: Fri, 12 Sep 2025 11:44:20 +0000
Message-ID: <442184.rc2343944025@nixpkgs.nixlore.dev>
In-Reply-To: <442184.rc2343934368@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev> <442184.rc2343934368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184#discussion_r2343944025
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
> @@ -64,24 +63,39 @@ buildPythonPackage {
> [...]
> +          ]
> +        else
> +          [
> +            "test.test_tcl"
> +            "test.test_tkinter"
> +            "test.test_ttk"
> +            "test.test_ttk_textonly"
> +          ];

Beat me to the punch, wanted to fix eval and enable tests where possible on darwin first ^^
