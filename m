From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps: update
Date: Thu, 23 Oct 2025 07:45:41 +0000
Message-ID: <454809.rc2454227107@nixpkgs.nixlore.dev>
In-Reply-To: <454809.patch.3ddaaa98aa87@nixpkgs.nixlore.dev>
References: <454809@nixpkgs.nixlore.dev> <454809.patch.3ddaaa98aa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454809#discussion_r2454227107
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/32.json b/pkgs/servers/nextcloud/packages/32.json
> @@ -340,19 +340,19 @@
> [...]
>      "licenses": [
>        "agpl"
>      ]
>    },
>    "tasks": {
> -    "hash": "sha256-Upa3dl+b97UV3KXLlcxeS6OzFBTIW+e3U/T9QJT6Pmw=",
> -    "url": "https://github.com/nextcloud/tasks/releases/download/v0.16.1/tasks.tar.gz",
> -    "version": "0.16.1",

I think something with nc4nix must be wrong, because this release only supported up to 31. When trying to actually use this app for 32, nextcloud-setup.service fails because the app is not compatible.
