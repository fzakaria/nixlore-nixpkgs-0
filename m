From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] nextcloudPackages: update
Date: Tue, 04 Nov 2025 10:34:05 +0000
Message-ID: <457851.rc2489844091@nixpkgs.nixlore.dev>
In-Reply-To: <457851.patch.978092b397df@nixpkgs.nixlore.dev>
References: <457851@nixpkgs.nixlore.dev> <457851.patch.978092b397df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457851#discussion_r2489844091
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/30.json b/pkgs/servers/nextcloud/packages/30.json
> @@ -210,8 +210,8 @@
>      ]
>    },
>    "maps": {
> -    "hash": "sha256-IupRymjs955TiUutzoTTMeESNfBmAp51l+oBaZwfdN0=",
> -    "url": "https://github.com/nextcloud/maps/releases/download/v1.6.0/maps-1.6.0.tar.gz",
> +    "hash": "sha256-E0S/CwXyye19lcuiONEQCyHJqlL0ZG1A9Q7oOTEZH1g=",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.6.0-3-nightly/maps-1.6.0-3-nightly.tar.gz",

Oh right, nc4nix still does this. Can you revert, please?
