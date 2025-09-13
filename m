From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 30.0.14 -> 30.0.15, 31.0.8 -> 31.0.9
Date: Sat, 13 Sep 2025 01:57:14 +0000
Message-ID: <442416.rc2345754630@nixpkgs.nixlore.dev>
In-Reply-To: <442416.patch.4a86c1d2f1b5@nixpkgs.nixlore.dev>
References: <442416@nixpkgs.nixlore.dev> <442416.patch.4a86c1d2f1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442416#discussion_r2345754630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/30.json b/pkgs/servers/nextcloud/packages/30.json
> @@ -190,28 +190,28 @@
> [...]
>        "agpl"
>      ]
>    },
>    "maps": {
> -    "hash": "sha256-IupRymjs955TiUutzoTTMeESNfBmAp51l+oBaZwfdN0=",
> -    "url": "https://github.com/nextcloud/maps/releases/download/v1.6.0/maps-1.6.0.tar.gz",
> +    "hash": "sha256-E0S/CwXyye19lcuiONEQCyHJqlL0ZG1A9Q7oOTEZH1g=",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.6.0-3-nightly/maps-1.6.0-3-nightly.tar.gz",

Please revert this to a non-nightly version.
