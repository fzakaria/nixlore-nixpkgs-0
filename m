From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wiim: init at 0.1.0
Date: Mon, 06 Apr 2026 00:16:36 +0000
Message-ID: <506849.rc3037534682@nixpkgs.nixlore.dev>
In-Reply-To: <506849.patch.6019bcd9324c@nixpkgs.nixlore.dev>
References: <506849@nixpkgs.nixlore.dev> <506849.patch.6019bcd9324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506849#discussion_r3037534682
X-GitHub-Login: SuperSandro2000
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

We have some https://github.com/Linkplay2020/wiim/tree/main/tests/wiim
