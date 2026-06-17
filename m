From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polonium: reinit at 1.1
Date: Wed, 17 Jun 2026 07:44:10 +0000
Message-ID: <532117.rc3426431275@nixpkgs.nixlore.dev>
In-Reply-To: <532117.patch.058d789545a6@nixpkgs.nixlore.dev>
References: <532117@nixpkgs.nixlore.dev> <532117.patch.058d789545a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532117#discussion_r3426431275
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  buildFlags = [
> +    "res"
> +    "src"
> +  ];
> +
> +  nativeBuildInputs = [
> +    kdePackages.kpackage
> +  ];

This isn't doing anything, we can remove it
