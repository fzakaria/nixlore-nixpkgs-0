From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compas: init at 2.15.1
Date: Sun, 22 Nov 2026 04:26:07 +0000
Message-ID: <519459.rc4656666116@nixpkgs.nixlore.dev>
In-Reply-To: <519459.patch.512bc62ad5b4@nixpkgs.nixlore.dev>
References: <519459@nixpkgs.nixlore.dev> <519459.patch.512bc62ad5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519459#discussion_r4656666116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compas/default.nix b/pkgs/development/python-modules/compas/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dependencies = [
> +    jsonschema
> +    networkx
> +    numpy
> +    scipy
> +    watchdog
> +  ];

That orderng is odd, we usually place dependencies after build-system
