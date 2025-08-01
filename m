From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 1
Date: Fri, 01 Aug 2025 09:24:58 +0000
Message-ID: <427524.rc2247437409@nixpkgs.nixlore.dev>
In-Reply-To: <427524.patch.f9461320ae05@nixpkgs.nixlore.dev>
References: <427524@nixpkgs.nixlore.dev> <427524.patch.f9461320ae05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427524#discussion_r2247437409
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

Is this change related to the migration to `by-name` ?
If not, perhaps it would be nice to have it in its own commit before doing the migration commit.
