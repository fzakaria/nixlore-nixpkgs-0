From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snapcraft: 8.10.2 -> 8.11.2
Date: Tue, 02 Sep 2025 20:17:55 +0000
Message-ID: <437557.rc2317066882@nixpkgs.nixlore.dev>
In-Reply-To: <437557.rc2316929417@nixpkgs.nixlore.dev>
References: <437557@nixpkgs.nixlore.dev> <437557.rc2316929417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437557#discussion_r2317066882
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
> @@ -18,23 +18,23 @@
> [...]
>  
>    postPatch = ''
>      substituteInPlace craft_archives/__init__.py \
>        --replace-fail "dev" "${version}"
>  
>      substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools==67.7.2" "setuptools"
> +      --replace-fail "setuptools>=69.0" "setuptools"

As in the whole replacement isn't needed, or this particular change? It failed to build without 🤔
