From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop abbradar
Date: Thu, 21 Aug 2025 10:02:17 +0000
Message-ID: <429059.rc2290551723@nixpkgs.nixlore.dev>
In-Reply-To: <429059.patch.978931902c68@nixpkgs.nixlore.dev>
References: <429059@nixpkgs.nixlore.dev> <429059.patch.978931902c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429059#discussion_r2290551723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8188,7 +8187,7 @@ with self;
>          artistic1
>          gpl1Plus
>        ];
> -      maintainers = with maintainers; [ ];
> +      maintainers = [ ];

Unrelated change, not necessarily a problem.
