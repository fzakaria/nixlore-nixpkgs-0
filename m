From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redis-om: 0.3.5 -> 1.1.0
Date: Mon, 08 Jun 2026 14:11:12 +0000
Message-ID: <517341.rc3373855464@nixpkgs.nixlore.dev>
In-Reply-To: <517341.patch.d22614f0c615@nixpkgs.nixlore.dev>
References: <517341@nixpkgs.nixlore.dev> <517341.patch.d22614f0c615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517341#discussion_r3373855464
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
> @@ -21,46 +23,49 @@
> [...]
>      unasync
> -    poetry-core
>    ];
>  
>    # it has not been maintained at all for a half year and some dependencies are outdated
>    # https://github.com/redis/redis-om-python/pull/554
>    # https://github.com/redis/redis-om-python/pull/577
>    pythonRelaxDeps = true;

Is that still the case?
