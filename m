From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Thu, 06 Nov 2025 14:29:13 +0000
Message-ID: <443046.rc2499174137@nixpkgs.nixlore.dev>
In-Reply-To: <443046.rc2499154557@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev> <443046.rc2499154557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#discussion_r2499174137
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -373,6 +373,6 @@ in
>    };
>  
>    meta = with lib; {

because the ast-grep script we use doesn't prefix `teams` inside `maintainers` - it is still needed here.

These are the special cases that would be fixed later on. Either manually or with more advanced scripting.
