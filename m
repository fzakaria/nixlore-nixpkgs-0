From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] casync: drop fuse as optional dependency
Date: Wed, 24 Jun 2026 13:34:57 +0000
Message-ID: <534923.rc3467485065@nixpkgs.nixlore.dev>
In-Reply-To: <534923.patch.c3fb5c66a30a@nixpkgs.nixlore.dev>
References: <534923@nixpkgs.nixlore.dev> <534923.patch.c3fb5c66a30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534923#discussion_r3467485065
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
> @@ -9,19 +9,22 @@
> [...]
>    selinuxSupport ? true,
>    udevSupport ? true,
>    glibcLocales,
>    rsync,
>    udevCheckHook,
>  }:
>  
> +assert lib.assertMsg (

Can you add a comment with the upstream issue about fuse3 support?
