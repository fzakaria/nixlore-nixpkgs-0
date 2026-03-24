From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Tue, 24 Mar 2026 08:46:51 +0000
Message-ID: <502350.rc2979933706@nixpkgs.nixlore.dev>
In-Reply-To: <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2979933706
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -105,7 +120,72 @@ buildPythonPackage (finalAttrs: {
> [...]
> +
> +    # network values are incoherent with the expected results
> +    # - all: U 0.04MB 440.0kB D 1.2MB 13.2MB T 1.24MB 13.64MB
> +    # + all: U 0.04MB 200.0kB D 1.2MB 6.0MB T 1.24MB 6.2MB
> +    "test_net_list_interface"
> +    "test_net_use_bits"
> +    "test_net_use_prefix"
> +    "test_net_single_interface"

This kind of errors should be reported upstream.
