From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sun, 25 Jan 2026 13:47:38 +0000
Message-ID: <444217.rc2725543679@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2725543679
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +      "--skip"
> +      "graph_tests::implicit::t_84a2738be35745da97a9b120c563b4b3"
> +    ];
> +
> +    meta = meta // {
> +      # See README of https://github.com/unageek/inari:
> +      # limited to platforms that are supported by the gmp-mpfr-sys crate.
> +      broken = stdenv.hostPlatform.isMsvc;

Very impressive your level of details.
