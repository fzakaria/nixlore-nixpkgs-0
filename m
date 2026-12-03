From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: prefer P-384 over X25519 and P-256
Date: Thu, 03 Dec 2026 17:07:49 +0000
Message-ID: <597111.rc4788390771@nixpkgs.nixlore.dev>
In-Reply-To: <597111.patch.aeb32216f4f8@nixpkgs.nixlore.dev>
References: <597111@nixpkgs.nixlore.dev> <597111.patch.aeb32216f4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597111#discussion_r4788390771
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -245,7 +245,7 @@ let
>              ${optionalString cfg.recommendedTlsSettings ''
>                # Consider https://configurator.tlsref.org/#server=nginx&config=intermediate as the lower bound
>  
> -              ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";
> +              ssl_conf_command Groups "X25519MLKEM768:P-384:X25519:P-256;

a `"` is missing here at the end
