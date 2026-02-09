From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:22:21 +0000
Message-ID: <482877.rc2780311028@nixpkgs.nixlore.dev>
In-Reply-To: <482877.r3770885505@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.r3770885505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780311028
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -99,7 +99,7 @@ let
>        GIT_AUTHOR_EMAIL= GIT_COMMITTER_EMAIL= \
>        GIT_AUTHOR_DATE='1/1/1970 00:00:00 +0000' GIT_COMMITTER_DATE='1/1/1970 00:00:00 +0000' \
>          git commit --allow-empty --message="Initial commit"
> -      (. '${../../../build-support/fetchgit/deterministic-git}'; make_deterministic_repo .)
> +      (. '${./deterministic-git}'; make_deterministic_repo .)

Why move it out of fetchgit?
