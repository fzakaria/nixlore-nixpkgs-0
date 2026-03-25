From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Wed, 25 Mar 2026 14:01:00 +0000
Message-ID: <503199.rc2988449223@nixpkgs.nixlore.dev>
In-Reply-To: <503199.patch.0fbb9827f2ed@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev> <503199.patch.0fbb9827f2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#discussion_r2988449223
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -847,7 +847,6 @@ in
>                findutils
>                gawk
>                gnused
> -              gnutar

I don't understand this line.
