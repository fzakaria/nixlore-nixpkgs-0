From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Tue, 09 Jun 2026 19:18:03 +0000
Message-ID: <529086.rc3383225366@nixpkgs.nixlore.dev>
In-Reply-To: <529086.rc3382177993@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.rc3382177993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3383225366
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -1,43 +1,73 @@
> [...]
> +    pytz
>      tzlocal
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"packaging==26.0"' '"packaging>=26.0"' \
> +      --replace '"trove-classifiers==2026.1.14.14"' '"trove-classifiers>=2026.1.14.14"'

fixed
