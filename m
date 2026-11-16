From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.perplexityai: 0.42.0 -> 0.46.1
Date: Mon, 16 Nov 2026 21:51:05 +0000
Message-ID: <589119.rc4592079295@nixpkgs.nixlore.dev>
In-Reply-To: <589119.rc4591965232@nixpkgs.nixlore.dev>
References: <589119@nixpkgs.nixlore.dev> <589119.rc4591965232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589119#discussion_r4592079295
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
> @@ -4,55 +4,46 @@
> [...]
> +    sed -i '/License :: OSI Approved/d' pyproject.toml
>    '';
>  
>    build-system = [
> -    hatch-fancy-pypi-readme
> -    hatchling
> +    setuptools
> +    wheel

Dropped. Thanks.
