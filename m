From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-messages: init at 0.10.0; nixos/lasuite-messages: init
Date: Sat, 03 Oct 2026 15:40:54 +0000
Message-ID: <569727.rc4173769704@nixpkgs.nixlore.dev>
In-Reply-To: <569727.patch.a8caac948659@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev> <569727.patch.a8caac948659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727#discussion_r4173769704
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpff-python/default.nix b/pkgs/development/python-modules/libpff-python/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      owner = "libyal";
> +      repo = "testdata";
> +      rev = "f018eb7c91c8356123b021ecd28ae894dd500210";
> +      hash = "sha256-YiEw0JZxFnKJGEsu+qZZnisHjafUA2HFloPlDH8j0d4=";
> +    })
> +  ];
> +
> +  sourceRoot = ".";

`sourceRoot = "libpff-release";` and copy the testdata in `postUnpack` looks better to me, what do you think?
