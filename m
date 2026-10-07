From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Wed, 07 Oct 2026 15:45:04 +0000
Message-ID: <516980.rc4208908033@nixpkgs.nixlore.dev>
In-Reply-To: <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r4208908033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -251,6 +300,29 @@ in
>          default = "immich";
>          description = "The database user for immich.";
>        };
> +      package = mkOption {

same for this
