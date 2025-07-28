From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Mon, 28 Jul 2025 19:04:48 +0000
Message-ID: <428153.rc2237606894@nixpkgs.nixlore.dev>
In-Reply-To: <428153.rc2237395999@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev> <428153.rc2237395999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#discussion_r2237606894
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -58,6 +58,24 @@ let
>        '';
>      });
>  
> +  drupalSettings =
> +    hostName: cfg:

OK let's leave 2 parameters for now, perhaps it would be nice to refactor later.

Also, I would simply avoid calling twice: `${drupalSettings hostName cfg}`
