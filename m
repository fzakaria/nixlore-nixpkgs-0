From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jaero: init at 1.0.4.14-unstable-2023-11-21
Date: Thu, 13 Nov 2025 13:38:17 +0000
Message-ID: <460681.rc2523508276@nixpkgs.nixlore.dev>
In-Reply-To: <460681@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681#discussion_r2523508276
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaero/remove-qmqtt-dependency.patch b/pkgs/by-name/ja/jaero/remove-qmqtt-dependency.patch
> @@ -0,0 +1,10 @@
> [...]
> +--- a/JAERO.pro
> ++++ b/JAERO.pro
> +@@ -13,7 +13,7 @@
> + 
> + DEFINES += JAERO_VERSION=\\\"v1.0.4.14\\\"
> + 
> +-QT       += multimedia core network gui svg sql qmqtt
> ++QT       += multimedia core network gui svg sql

this could be done with a single `substituteInPlace` call
