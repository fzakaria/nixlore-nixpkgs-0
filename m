From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: 0.1.3 -> 0.2.0
Date: Wed, 03 Dec 2025 07:55:06 +0000
Message-ID: <467206.rc2584017296@nixpkgs.nixlore.dev>
In-Reply-To: <467206.rc2583489736@nixpkgs.nixlore.dev>
References: <467206@nixpkgs.nixlore.dev> <467206.rc2583489736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467206#discussion_r2584017296
X-GitHub-Login: con-f-use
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

Ah yes, I had initially just commented it out to see if the patch was still necessary. Saw that it wasn't. Deleted the patch and forgot about the comment. Done.
