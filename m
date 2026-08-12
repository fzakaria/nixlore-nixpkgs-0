From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Wed, 12 Aug 2026 11:45:41 +0000
Message-ID: <548899.rc3766066019@nixpkgs.nixlore.dev>
In-Reply-To: <548899@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3766066019
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/loops.nix b/nixos/modules/services/web-apps/loops.nix
> @@ -0,0 +1,547 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

inline this with lib

AFAIK the nixpkgs lint should caught that
