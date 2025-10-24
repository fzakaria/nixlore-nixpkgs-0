From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps: update
Date: Fri, 24 Oct 2025 15:38:56 +0000
Message-ID: <454809.rc2461056197@nixpkgs.nixlore.dev>
In-Reply-To: <454809.rc2454227107@nixpkgs.nixlore.dev>
References: <454809@nixpkgs.nixlore.dev> <454809.rc2454227107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454809#discussion_r2461056197
X-GitHub-Login: dschrempf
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

Right! Thanks for updating this and spotting this problem. I am having this exact issue with `nextcloud-setup.service`!
