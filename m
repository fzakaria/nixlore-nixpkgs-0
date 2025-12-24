From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Wed, 24 Dec 2025 11:53:39 +0000
Message-ID: <473479.rc2645528445@nixpkgs.nixlore.dev>
In-Reply-To: <473479@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2645528445
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -364,6 +364,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      slurmrestd = 328;

I wonder if this is necessary. Do we need a fixed UID/GID or would a dynamic/non-fixes UID sufficient for the restd?
