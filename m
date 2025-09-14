From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: small refactor
Date: Sun, 14 Sep 2025 15:44:52 +0000
Message-ID: <437595.rc2347401423@nixpkgs.nixlore.dev>
In-Reply-To: <437595.rc2347391172@nixpkgs.nixlore.dev>
References: <437595@nixpkgs.nixlore.dev> <437595.rc2347391172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437595#discussion_r2347401423
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -9,16 +9,17 @@
> [...]
> -    rev = "n${version}";
> +  source ? fetchFromGitea {
> +    domain = "code.ffmpeg.org";
> +    owner = "FFmpeg";
> +    repo = "FFmpeg";
> +    tag = "n${version}";
>      inherit hash;
>    },

I thought I read that they are switching over to it, but reading the release notes again, yeah, it just mentions that they are also accepting contributions over it, nothing about changing over to it.
