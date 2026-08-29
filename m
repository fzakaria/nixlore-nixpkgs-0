From: "jamerrq" <jamerrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Sat, 29 Aug 2026 23:11:37 +0000
Message-ID: <434628.rc3887921994@nixpkgs.nixlore.dev>
In-Reply-To: <434628.rc3610471719@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev> <434628.rc3610471719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628#discussion_r3887921994
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-h2QSfABDSqhbf8ocBkgA5+qQe7NibM1LWD8OkRsBQHA=";
> +  };
> +
> +  patches = [ ./setup.patch ];
> +
> +  build-system = [
> +    setuptools
> +    wheel

ok
