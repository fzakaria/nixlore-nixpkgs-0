From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fava-investor: init at 1.0.1
Date: Sun, 23 Nov 2025 00:15:40 +0000
Message-ID: <461746.rc2553529764@nixpkgs.nixlore.dev>
In-Reply-To: <461746.rc2553423983@nixpkgs.nixlore.dev>
References: <461746@nixpkgs.nixlore.dev> <461746.rc2553423983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461746#discussion_r2553529764
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  python-dateutil,
> +  setuptools,
> +  setuptools-scm,
> +  tabulate,
> +  yfinance,
> +}:
> +buildPythonPackage rec {
> +  pname = "fava_investor";

Oops, thanks.
