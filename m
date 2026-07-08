From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Wed, 08 Jul 2026 12:06:21 +0000
Message-ID: <536963.rc3543756876@nixpkgs.nixlore.dev>
In-Reply-To: <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3543756876
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    colour
> +    matplotlib
> +  ];
> +
> +  preCheck = ''
> +    # silence matplotlib warning
> +    export MPLCONFIGDIR=$(mktemp -d)
> +  '';

If these are harmless, I'd remove this, to keep the expression cleaner.
