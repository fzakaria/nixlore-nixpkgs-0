From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.apps.onlyoffice: 10.2.0 -> 10.1.2
Date: Wed, 23 Sep 2026 12:27:28 +0000
Message-ID: <566003.rc4082391088@nixpkgs.nixlore.dev>
In-Reply-To: <566003.rc4082295208@nixpkgs.nixlore.dev>
References: <566003@nixpkgs.nixlore.dev> <566003.rc4082295208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566003#discussion_r4082391088
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/35.json b/pkgs/servers/nextcloud/packages/35.json
> @@ -300,9 +300,9 @@
> [...]
>    },
>    "onlyoffice": {
> -    "hash": "sha256-QX2OJKoArx9pFoZBdeXXSc6K0UGzpUCZ6imZJSnBeQc=",
> -    "url": "https://github.com/ONLYOFFICE/onlyoffice-nextcloud/releases/download/v10.2.0/onlyoffice.tar.gz",
> -    "version": "10.2.0",
> +    "hash": "sha256-QaohaMbw7bncBqreb5W8XngzqqwqALnsGgT494xfr/E=",
> +    "url": "https://github.com/ONLYOFFICE/onlyoffice-nextcloud/releases/download/v10.1.2/onlyoffice.tar.gz",
> +    "version": "10.1.2",

that makes sense, removed that change from the PR (haven't tested if it works on 35 though)
