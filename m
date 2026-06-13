From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 21:03:45 +0000
Message-ID: <523179.rc3408605610@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408605610
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-opensonic/default.nix b/pkgs/development/python-modules/py-opensonic/default.nix
> @@ -5,27 +5,29 @@
> [...]
> -    requests
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "mashumaro"
>    ];
>  
>    doCheck = false; # no tests

enable tests

https://github.com/khers/py-opensonic/blob/main/test/test_connection.py
