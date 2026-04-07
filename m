From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wiim: init at 0.1.0
Date: Tue, 07 Apr 2026 04:41:20 +0000
Message-ID: <506849.rc3042888887@nixpkgs.nixlore.dev>
In-Reply-To: <506849.rc3037534682@nixpkgs.nixlore.dev>
References: <506849@nixpkgs.nixlore.dev> <506849.rc3037534682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506849#discussion_r3042888887
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wiim/default.nix b/pkgs/development/python-modules/wiim/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    aiohttp
> +    async-upnp-client
> +  ];
> +
> +  # no tests in repository

Whoops! Looks good now.
