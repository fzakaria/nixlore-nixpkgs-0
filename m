From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgpool: 4.6.4 -> 4.7.1
Date: Mon, 09 Mar 2026 23:35:28 +0000
Message-ID: <484902.rc2908504579@nixpkgs.nixlore.dev>
In-Reply-To: <484902.rc2908375809@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev> <484902.rc2908375809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902#discussion_r2908504579
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
> @@ -1,58 +1,97 @@
> [...]
> +    ./darwin-strchrnul.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    bison
> +    flex
> +    libtool

Indeed thanks! I removed `libtool` from `nativeBuildInputs`
