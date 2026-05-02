From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 02 May 2026 09:00:30 +0000
Message-ID: <515775.rc3176422457@nixpkgs.nixlore.dev>
In-Reply-To: <515775.patch.202698fe2842@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev> <515775.patch.202698fe2842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#discussion_r3176422457
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adaptagrams/package.nix b/pkgs/by-name/ad/adaptagrams/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  autoreconfHook,
> +  pkg-config,
> +  cairomm,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "adaptagrams";

adaptagrams has multiple components. 
If we package one of those (cola) and call it adaptagrams, this will mislead other people who would need other components.
