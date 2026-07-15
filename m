From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.stone: 3.3.9 -> 3.5.2, python3Packages.dropbox: 12.0.2 -> 12.2.0
Date: Wed, 15 Jul 2026 17:51:28 +0000
Message-ID: <541970.rc3589582698@nixpkgs.nixlore.dev>
In-Reply-To: <541970.rc3589046106@nixpkgs.nixlore.dev>
References: <541970@nixpkgs.nixlore.dev> <541970.rc3589046106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541970#discussion_r3589582698
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stone/default.nix b/pkgs/development/python-modules/stone/default.nix
> @@ -8,33 +8,38 @@
> [...]
> +    setuptools
> +    setuptools-scm
> +  ];
> 
>    dependencies = [
>      jinja2
> -    ply
> -    six

Good point, done.
Same applied to `dropbox`, so I cleaned that up as well.
