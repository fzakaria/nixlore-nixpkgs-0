From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: ensure config file exists initially
Date: Sun, 29 Mar 2026 09:30:31 +0000
Message-ID: <504535.rc3005943521@nixpkgs.nixlore.dev>
In-Reply-To: <504535.rc3005718351@nixpkgs.nixlore.dev>
References: <504535@nixpkgs.nixlore.dev> <504535.rc3005718351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504535#discussion_r3005943521
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -84,7 +84,7 @@ in
>        tor = 35;
>        cups = 36;
>        foldingathome = 37;
> -      #sabnzbd = 38; # dropped in 25.11
> +      #sabnzbd = 38; # dropped in 26.05

Comment was originally added when I was still hoping to land #416165 in time for 25.11, and when I missed the deadline I forgot to change the comment.
