From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysfcgal: init at 2.2.0
Date: Mon, 09 Feb 2026 09:11:39 +0000
Message-ID: <488613.rc2781474251@nixpkgs.nixlore.dev>
In-Reply-To: <488613.rc2781399423@nixpkgs.nixlore.dev>
References: <488613@nixpkgs.nixlore.dev> <488613.rc2781399423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488613#discussion_r2781474251
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    icontract
> +  ];
> +
> +  preCheck = ''
> +    rm -rf pysfcgal

I've seen similar fix in some other python packages we maintain.
