From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Wed, 15 Jul 2026 04:26:09 +0000
Message-ID: <464333.rc3584451126@nixpkgs.nixlore.dev>
In-Reply-To: <464333.patch.788e084c8525@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev> <464333.patch.788e084c8525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#discussion_r3584451126
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -205,9 +205,9 @@ let
>              ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
>  
>              ${optionalString cfg.recommendedTlsSettings ''
> -              # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
> +              # Consider https://ssl-config.mozilla.org/#server=nginx&config=intermediate as the lower bound

Note this link now 404s, Mizilla retired the service in favour of https://configurator.tlsref.org/. Old links are not migrated
