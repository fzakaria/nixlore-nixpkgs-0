From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lact: allow configuring declaratively
Date: Sat, 16 Aug 2025 07:07:02 +0000
Message-ID: <427876.rc2280283954@nixpkgs.nixlore.dev>
In-Reply-To: <427876.rc2232791919@nixpkgs.nixlore.dev>
References: <427876@nixpkgs.nixlore.dev> <427876.rc2232791919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427876#discussion_r2280283954
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -7,6 +7,7 @@
>  
>  let
>    cfg = config.services.lact;
> +  configFile = pkgs.writers.writeJSON "lact-config.json" cfg.settings;

My new motherboard arrived yesterday, I'll update this hopefully tonight if my PC decides to boot.
