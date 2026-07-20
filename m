From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: create empty cache output
Date: Mon, 20 Jul 2026 10:33:50 +0000
Message-ID: <542640.rc3613616027@nixpkgs.nixlore.dev>
In-Reply-To: <542640.rc3613398553@nixpkgs.nixlore.dev>
References: <542640@nixpkgs.nixlore.dev> <542640.rc3613398553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542640#discussion_r3613616027
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
> @@ -7,6 +7,10 @@ let
>  
>    machineNames = map machineSafe manImplementations;
>  
> +  emptyManualPages = pkgs.runCommand "empty-man-pages" { } ''

> Honestly, I don't know. I assumed the reported configuration represents a real use case and focused on making the derivation handle the empty input. You are right that disabling man-db would avoid the issue. Thank you.

It is pretty annoying that you spend time & energy to solve an issue that neither you or your accompanying AI agent don't fully understand, and you waste the time of humans involved.
