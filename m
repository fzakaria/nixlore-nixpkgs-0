From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.activemq: init
Date: Mon, 22 Dec 2025 00:00:51 +0000
Message-ID: <473125.rc2638210102@nixpkgs.nixlore.dev>
In-Reply-To: <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev> <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125#discussion_r2638210102
X-GitHub-Login: anthonyroussel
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

Note: should be `/var/lib/activemq` to respect [FHS](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s08.html), I plan to change/fix that in another PR.
