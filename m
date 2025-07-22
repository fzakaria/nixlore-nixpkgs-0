From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mealie: 2.8.0 -> 3.0.2
Date: Tue, 22 Jul 2025 14:52:22 +0000
Message-ID: <427176.rc2222808795@nixpkgs.nixlore.dev>
In-Reply-To: <427176.rc2222806235@nixpkgs.nixlore.dev>
References: <427176@nixpkgs.nixlore.dev> <427176.rc2222806235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427176#discussion_r2222808795
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -11,20 +11,19 @@
>  }:
>  
>  let
> -  version = "2.8.0";
> +  version = "3.0.1";

Notably it contains a patch for an XSS vulnerability.
