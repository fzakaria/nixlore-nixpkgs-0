From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:11:39 +0000
Message-ID: <495625.rc2869885715@nixpkgs.nixlore.dev>
In-Reply-To: <495625.r3873454139@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev> <495625.r3873454139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#discussion_r2869885715
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -322,7 +322,7 @@ with pkgs;
>    chef-cli = callPackage ../tools/misc/chef-cli { };
>  
>    coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
> -
> +

A small leftover that need to be removed
