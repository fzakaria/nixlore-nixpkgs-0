From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rvvm: 0.6 -> 0.6-unstable-2025-10-02, add dramforever as maintainer, add updateScript
Date: Sat, 11 Oct 2025 07:49:39 +0000
Message-ID: <450920.rc2422574626@nixpkgs.nixlore.dev>
In-Reply-To: <450920.patch.f15b920bae66@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev> <450920.patch.f15b920bae66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920#discussion_r2422574626
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
> @@ -64,7 +60,10 @@ stdenv.mkDerivation rec {
>        mpl20
>      ];
>      platforms = platforms.linux ++ platforms.darwin;

Oh, I should probably gate some deps with `lib.meta.availableOn`
