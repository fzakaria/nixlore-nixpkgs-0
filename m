From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubase: init at 0-unstable-2024-03-07
Date: Thu, 25 Sep 2025 10:39:07 +0000
Message-ID: <445994.rc2378624893@nixpkgs.nixlore.dev>
In-Reply-To: <445994.rc2378561437@nixpkgs.nixlore.dev>
References: <445994@nixpkgs.nixlore.dev> <445994.rc2378561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445994#discussion_r2378624893
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubase/package.nix b/pkgs/by-name/ub/ubase/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ libxcrypt ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

The reason why I did not use placeholder is
https://discourse.nixos.org/t/what-is-the-difference-between-placeholder-out-and-out/4862/2

> $out should always be preferred when possible

So now idk.

EDIT: Wait, I just realized here out is a command, not a variable.
