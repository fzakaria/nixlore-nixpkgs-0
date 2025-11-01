From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: migrate to by-name
Date: Sat, 01 Nov 2025 22:04:27 +0000
Message-ID: <457621.rc2483969826@nixpkgs.nixlore.dev>
In-Reply-To: <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
References: <457621@nixpkgs.nixlore.dev> <457621.patch.47502d47722c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457621#discussion_r2483969826
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox/package.nix b/pkgs/by-name/do/dosbox/package.nix
> @@ -96,6 +100,7 @@ stdenv.mkDerivation rec {
>        environment is complete enough to run many classic MS-DOS games completely
>        unmodified. In order to utilize all of DOSBox's features you need to first
>        understand some basic concepts about the MS-DOS environment.
> +

Why did you add this line?
