From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Fri, 07 Aug 2026 21:59:43 +0000
Message-ID: <538223.rc3739017902@nixpkgs.nixlore.dev>
In-Reply-To: <538223.rc3652892658@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.rc3652892658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3739017902
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -22,39 +25,50 @@ let
> [...]
> -    libunarr
> +    qt6.qtsvg
> +    qt6.qtbase
> +    zlib
> +    bzip2
> +    xz
> +    gtk3
>    ];

I see that you just deleted the `lib` and `include` directories. This is not the root of the problem, just the symptom. I recommend that you just use the patch I provided above. Maybe I'll upstream it, if it hasn't been already.

Also your file formatting is incorrect, so the CI is complaining.
