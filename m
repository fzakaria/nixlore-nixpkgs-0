From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Wed, 27 Aug 2025 17:47:02 +0000
Message-ID: <433029.rc2304861781@nixpkgs.nixlore.dev>
In-Reply-To: <433029.rc2304176679@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev> <433029.rc2304176679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#discussion_r2304861781
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sebaubuntu-libs/default.nix b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dependencies = [
> +    gitpython
> +    pyelftools
> +    requests
> +  ];
> +
> +  # Module has no tests
> +  doCheck = false;

This was suggested to me in a similar package, which I also applied here: https://github.com/NixOS/nixpkgs/pull/433030#discussion_r2271444708
