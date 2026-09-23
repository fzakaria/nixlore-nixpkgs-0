From: "STRUCTiX" <STRUCTiX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fokus: 2.3.3 -> 3.1.3
Date: Wed, 23 Sep 2026 12:52:23 +0000
Message-ID: <547091.rc4082611634@nixpkgs.nixlore.dev>
In-Reply-To: <547091.rc3696443360@nixpkgs.nixlore.dev>
References: <547091@nixpkgs.nixlore.dev> <547091.rc3696443360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547091#discussion_r4082611634
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fokus/package.nix b/pkgs/by-name/fo/fokus/package.nix
> @@ -8,22 +8,23 @@
> [...]
>      repo = "focus-plasmoid";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-S/0hAAt9zzj8pP5juFDvT0Z2B+GKpFnBsIVdJjSEakI=";
> +    hash = "sha256-xaiXeAjTOdCMfdltUgjaLZ7V0JYjl9DQYgyVI2y8A2Y=";
>    };
>  
>    dontWrapQtApps = true;
> +  dontBuild = true;

Thank you for the hint. Fixed now.
