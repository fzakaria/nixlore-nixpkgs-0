From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordcraft: 0.6.1 -> 0.18.0
Date: Mon, 09 Nov 2026 07:47:36 +0000
Message-ID: <580457.rc4510439683@nixpkgs.nixlore.dev>
In-Reply-To: <580457.patch.c65f2f1d3283@nixpkgs.nixlore.dev>
References: <580457@nixpkgs.nixlore.dev> <580457.patch.c65f2f1d3283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580457#discussion_r4510439683
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
> @@ -37,75 +39,61 @@ let
> [...]
> -        "text/x-tex"
> -        "text/html"
> -        "text/plain"
> -      ];
> -    })
> -  ];
> +  # aws-lc-sys >= 0.42 is forced onto the system library by the nixpkgs crate
> +  # override (AWS_LC_SYS_USE_SYSTEM=1) and does not find it unless it is here.

Superfluous comments, let's remove them
