From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 6.5.2 -> 7.0.0
Date: Fri, 06 Mar 2026 19:25:36 +0000
Message-ID: <497156.rc2897470983@nixpkgs.nixlore.dev>
In-Reply-To: <497156.patch.3bbdf0ae9628@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev> <497156.patch.3bbdf0ae9628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156#discussion_r2897470983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -282,6 +282,7 @@ in
>                root = "${config.services.zammad.package}/public/";
>                extraConfig = # nginx
>                  ''
> +                  proxy_http_version 1.1;

Please set recommendedProxySettings instead.
