From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ameba: 1.6.4 -> 1.7.0
Date: Sat, 05 Sep 2026 19:09:36 +0000
Message-ID: <556782.rc3941751174@nixpkgs.nixlore.dev>
In-Reply-To: <556782.rc3887411134@nixpkgs.nixlore.dev>
References: <556782@nixpkgs.nixlore.dev> <556782.rc3887411134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556782#discussion_r3941751174
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ameba/package.nix b/pkgs/by-name/am/ameba/package.nix
> @@ -1,21 +1,21 @@
> [...]
>    fetchFromGitHub,
> -  crystal_1_17,
> +  crystal_1_19,
>    coreutils,
>  }:
>  let
> -  crystal = crystal_1_17;
> +  crystal = crystal_1_19;

I missed this comment. Updated to `crystal` 👍
