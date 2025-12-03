From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: 0.1.3 -> 0.2.0
Date: Wed, 03 Dec 2025 03:20:36 +0000
Message-ID: <467206.rc2583489736@nixpkgs.nixlore.dev>
In-Reply-To: <467206.patch.522a5ceae962@nixpkgs.nixlore.dev>
References: <467206@nixpkgs.nixlore.dev> <467206.patch.522a5ceae962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467206#discussion_r2583489736
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -5,18 +5,18 @@
>  }:
>  buildGoModule rec {
>    pname = "gokey";
> -  version = "0.1.3";
> +  version = "0.2.0";
>  
> -  patches = [ ./version.patch ];
> +  # patches = [ ./version.patch ];

We can simply drop this comment.
