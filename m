From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-vpn: 4.16.5 -> 4.18.5
Date: Sat, 03 Oct 2026 16:11:22 +0000
Message-ID: <569789.rc4173869240@nixpkgs.nixlore.dev>
In-Reply-To: <569789.patch.4b34f39907aa@nixpkgs.nixlore.dev>
References: <569789@nixpkgs.nixlore.dev> <569789.patch.4b34f39907aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569789#discussion_r4173869240
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
> @@ -14,16 +14,22 @@
> [...]
>      owner = "ProtonVPN";
>      repo = "proton-vpn-gtk-app";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-wClBUF5bz+bVt9w7LQGfU3mKnEtgax8GXnGNyH2/obU=";
> +    hash = "sha256-7ucQFJ3BCisCSiAi5kcnki4lS6djsLO+BgpK9khZaGU=";
>    };
>  
> +  postPatch = ''

Maybe it'd be better to send a PR upstream and use a patch here for this.
