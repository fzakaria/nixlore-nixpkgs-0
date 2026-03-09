From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.activemq: init
Date: Mon, 09 Mar 2026 23:07:04 +0000
Message-ID: <473125.rc2908393097@nixpkgs.nixlore.dev>
In-Reply-To: <473125.rc2638210102@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev> <473125.rc2638210102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125#discussion_r2908393097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
> @@ -54,6 +56,7 @@ in
>            an activemq.xml configuration file in it.
>          '';
>        };
> +
>        baseDir = lib.mkOption {
>          type = lib.types.str;
>          default = "/var/activemq";

Make sure it depends on stateVersion
