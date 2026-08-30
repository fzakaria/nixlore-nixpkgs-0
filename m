From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount-plugin-tax-uk: init at unstable-2026-07-04
Date: Sun, 30 Aug 2026 18:37:54 +0000
Message-ID: <538628.rc3890200578@nixpkgs.nixlore.dev>
In-Reply-To: <538628.rc3888188787@nixpkgs.nixlore.dev>
References: <538628@nixpkgs.nixlore.dev> <538628.rc3888188787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538628#discussion_r3890200578
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount-plugin-tax-uk/default.nix b/pkgs/development/python-modules/beancount-plugin-tax-uk/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  setuptools,
> +  setuptools-scm,
> +  xlsxwriter,
> +}:
> +
> +buildPythonPackage {
> +  pname = "beancount-plugin-tax-uk";
> +  version = "unstable-2026-07-04";

Ooo thanks, missed that.
