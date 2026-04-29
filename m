From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Wed, 29 Apr 2026 00:28:17 +0000
Message-ID: <473480.rc3157980187@nixpkgs.nixlore.dev>
In-Reply-To: <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r3157980187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    makeWrapper
> +    ncurses
> +    python3
> +    texinfo
> +    unzip
> +    wget
> +    which
> +  ];

Please split the tools into buildInputs accordingly.
