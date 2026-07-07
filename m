From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpond: init at 0-unstable-2025-11-23
Date: Tue, 07 Jul 2026 14:35:55 +0000
Message-ID: <538252.rc3537319948@nixpkgs.nixlore.dev>
In-Reply-To: <538252.patch.4e722f57f57d@nixpkgs.nixlore.dev>
References: <538252@nixpkgs.nixlore.dev> <538252.patch.4e722f57f57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538252#discussion_r3537319948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpond/package.nix b/pkgs/by-name/cp/cpond/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "cpond";
> +    rev = "b6d2827c73080b144ff07a70ec61757baff6a73b";
> +    hash = "sha256-feRGJ2CIa82eEiGG65WwFlh6dhhIvhW70FJMObWvi1Q=";
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  preBuild = ''

This should be done in postPatch or postConfigure if the file is only generated in configurePhase
