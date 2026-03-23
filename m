From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Mon, 23 Mar 2026 21:45:33 +0000
Message-ID: <502350.rc2977773728@nixpkgs.nixlore.dev>
In-Reply-To: <502350.rc2975706803@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.rc2975706803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2977773728
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -105,7 +119,71 @@ buildPythonPackage (finalAttrs: {
> [...]
> +
> +    # net value mismatch
> +    "test_net_list_interface"
> +    "test_net_use_bits"
> +    "test_net_use_prefix"
> +    "test_net_single_interface"
> +
> +    # formatting issue afer migration

Well turns out i was missing `isort` :D
- https://github.com/qtile/qtile/issues/5035
