From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove admin user creation during installation
Date: Thu, 08 Oct 2026 16:40:09 +0000
Message-ID: <571775.rc4221664421@nixpkgs.nixlore.dev>
In-Reply-To: <571775.patch.ab1d29b65f8f@nixpkgs.nixlore.dev>
References: <571775@nixpkgs.nixlore.dev> <571775.patch.ab1d29b65f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571775#discussion_r4221664421
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -670,22 +669,6 @@ in
>            with installations that were originally provisioned with Nextcloud <20.
>          '';
>        };
> -      adminuser = lib.mkOption {

Instead of just removing it shouldn't we add a `lib.mkRemovedOptionModule` that tells the user what do to instead?
