From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 1
Date: Fri, 01 Aug 2025 11:06:52 +0000
Message-ID: <427524.rc2247702879@nixpkgs.nixlore.dev>
In-Reply-To: <427524.rc2247437409@nixpkgs.nixlore.dev>
References: <427524@nixpkgs.nixlore.dev> <427524.rc2247437409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427524#discussion_r2247702879
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weka/package.nix b/pkgs/by-name/we/weka/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  jre,
> +  openjdk11,

Oh indeed, my bad, ignore me :)
