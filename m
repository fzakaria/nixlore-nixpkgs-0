From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 07 Nov 2025 02:42:49 +0000
Message-ID: <455502.rc2501495830@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500459601@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500459601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2501495830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    hash = "sha256-dZ5gVcrBNeyyZ10rU0HQaHUisL3sBZanTusPjMME8lk=";
> +  };
> +
> +  patches = [
> +    ./sqlite.patch
> +  ];
> +
> +  nodejs = nodejs;

No, the override is possible thanks to the nodejs argument at the top.
