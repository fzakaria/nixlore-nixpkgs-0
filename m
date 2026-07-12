From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Sun, 12 Jul 2026 21:10:25 +0000
Message-ID: <535053.rc3567129316@nixpkgs.nixlore.dev>
In-Reply-To: <535053.rc3567083132@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.rc3567083132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3567129316
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simp-sexp/default.nix b/pkgs/development/python-modules/simp-sexp/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    inherit version;
> +    hash = "sha256-/oX60pEHmrW8oYHCKCguJbwN9wdBwN7lk6Qha4eYC1o=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];

Done, thanks!
