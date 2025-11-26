From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Wed, 26 Nov 2025 16:54:40 +0000
Message-ID: <443046.rc2565762403@nixpkgs.nixlore.dev>
In-Reply-To: <443046.rc2499154557@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev> <443046.rc2499154557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#discussion_r2565762403
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -373,6 +373,6 @@ in
>    };
>  
>    meta = with lib; {

This is addressed now too.
