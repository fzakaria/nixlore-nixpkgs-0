From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.8.12 -> 2.9.7
Date: Fri, 17 Apr 2026 14:39:32 +0000
Message-ID: <510908.rc3101110880@nixpkgs.nixlore.dev>
In-Reply-To: <510908.patch.15cfbe8a7e4a@nixpkgs.nixlore.dev>
References: <510908@nixpkgs.nixlore.dev> <510908.patch.15cfbe8a7e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510908#discussion_r3101110880
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -13,23 +13,21 @@
> [...]
>  }:
> -
>  /*
> -    XXX IMPORTANT
> +  XXX IMPORTANT
>  
> -    Make sure to check if the `vendorHash` of `buildComposerProject2` changes when updating!
> -    See https://github.com/NixOS/nixpkgs/issues/451395

Please undo unrelated changes.
