From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: fix build
Date: Sat, 11 Oct 2025 08:17:23 +0000
Message-ID: <450785.rc2422603269@nixpkgs.nixlore.dev>
In-Reply-To: <450785.rc2422272814@nixpkgs.nixlore.dev>
References: <450785@nixpkgs.nixlore.dev> <450785.rc2422272814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450785#discussion_r2422603269
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glyr/package.nix b/pkgs/by-name/gl/glyr/package.nix
> @@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1miwbqzkhg0v3zysrwh60pj9sv6ci4lzq2vq2hhc6pc6hdyh8xyr";
>    };
>  
> +  # https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=51addb56510c82d88ebac65d9ca4c8ca8e005693
> +  patches = [ ./glyr-1.0.10-curl.patch ];

Thanks, done!
