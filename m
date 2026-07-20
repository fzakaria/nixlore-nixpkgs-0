From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: create empty cache output
Date: Mon, 20 Jul 2026 10:48:34 +0000
Message-ID: <542640.rc3613689747@nixpkgs.nixlore.dev>
In-Reply-To: <542640.rc3613398553@nixpkgs.nixlore.dev>
References: <542640@nixpkgs.nixlore.dev> <542640.rc3613398553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542640#discussion_r3613689747
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
> @@ -7,6 +7,10 @@ let
>  
>    machineNames = map machineSafe manImplementations;
>  
> +  emptyManualPages = pkgs.runCommand "empty-man-pages" { } ''

You're right. I should have better understood and checked the actual use case before opening the PR and asking you for review. I'm very sorry that I wasted your time. I learned from it. Thanks for clarifying.
