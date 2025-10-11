From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud32.packages.apps.gpoddersync: init at 3.13.1
Date: Sat, 11 Oct 2025 14:48:44 +0000
Message-ID: <450804.rc2422917014@nixpkgs.nixlore.dev>
In-Reply-To: <450804.rc2422852777@nixpkgs.nixlore.dev>
References: <450804@nixpkgs.nixlore.dev> <450804.rc2422852777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450804#discussion_r2422917014
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/32.json b/pkgs/servers/nextcloud/packages/32.json
> @@ -109,6 +109,16 @@
>        "agpl"
>      ]
>    },
> +  "gpoddersync": {
> +    "hash": "sha256-sRbfbybE+/GocBm5IA4ws0v33Zn65VypwjLoiSGXb8k=",
> +    "url": "https://github.com/thrillfall/nextcloud-gpodder/releases/download/3.13/gpoddersync.tar.gz",
> +    "version": "3.12.0",

Still seems to get reverted when running `generators.sh` (or some update script), is the metadata in the upstream tagged commit bad maybe?
