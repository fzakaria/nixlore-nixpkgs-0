From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: mark linux as broken
Date: Fri, 30 Jan 2026 21:09:32 +0000
Message-ID: <484305.rc2747992197@nixpkgs.nixlore.dev>
In-Reply-To: <484305.rc2747710764@nixpkgs.nixlore.dev>
References: <484305@nixpkgs.nixlore.dev> <484305.rc2747710764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484305#discussion_r2747992197
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -802,6 +802,7 @@ stdenv.mkDerivation {
>      teams = [ lib.teams.swift ];
>      license = lib.licenses.asl20;
>      platforms = with lib.platforms; linux ++ darwin;
> +    broken = true; # See https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3803535265 more infromation

This message will change as I have been busy with some nixcpp development finishing that off, before working on this pr again. Also please see this comment https://github.com/NixOS/nixpkgs/pull/484305#issuecomment-3821839307
