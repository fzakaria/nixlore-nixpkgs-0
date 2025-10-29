From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Wed, 29 Oct 2025 19:39:20 +0000
Message-ID: <454801.rc2475106285@nixpkgs.nixlore.dev>
In-Reply-To: <454801.rc2475048356@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.rc2475048356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2475106285
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    libgit2
> +    qt6.qtbase
> +    qt6.qtdeclarative
> +    qt6.qtwayland
> +  ];
> +
> +  # Install shell completion on Linux (with xvfb-run)
> +  postInstall = ''

I guess the PR needs more approvals too...
