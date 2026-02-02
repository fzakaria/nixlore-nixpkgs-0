From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydivsufsort: init at 0.0.20
Date: Mon, 02 Feb 2026 20:58:59 +0000
Message-ID: <482895.rc2756104856@nixpkgs.nixlore.dev>
In-Reply-To: <482895.rc2755840594@nixpkgs.nixlore.dev>
References: <482895@nixpkgs.nixlore.dev> <482895.rc2755840594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482895#discussion_r2756104856
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydivsufsort/default.nix b/pkgs/development/python-modules/pydivsufsort/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  build-system = [ setuptools ];
> +  dependencies = [
> +    cython
> +    numpy
> +  ];
> +
> +  meta = {
> +    description = "Python package for string algorithms";

Done!
