From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.edgartools: init at 5.62.1
Date: Wed, 04 Nov 2026 14:04:11 +0000
Message-ID: <582901.rc4468494662@nixpkgs.nixlore.dev>
In-Reply-To: <582901.patch.d18e181e1403@nixpkgs.nixlore.dev>
References: <582901@nixpkgs.nixlore.dev> <582901.patch.d18e181e1403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582901#discussion_r4468494662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edgartools/default.nix b/pkgs/development/python-modules/edgartools/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-ToxP6B9rgtAaaySnCdT1/hZfRxxnFgLZJMc5awclNAg=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  # nixpkgs ships an older certifi than upstream's floor; edgartools only uses
> +  # it through httpx's default CA bundle.

no comment needed
