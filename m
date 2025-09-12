From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ovn: enable tests
Date: Fri, 12 Sep 2025 02:30:52 +0000
Message-ID: <442257.rc2342790590@nixpkgs.nixlore.dev>
In-Reply-To: <442257.patch.c87bf086885c@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev> <442257.patch.c87bf086885c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257#discussion_r2342790590
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
> @@ -45,6 +44,16 @@ stdenv.mkDerivation rec {
>      xdp-tools
>    ];
>  
> +  postPatch = ''

I will contribute it upstream later this week.
