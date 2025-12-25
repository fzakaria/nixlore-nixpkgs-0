From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Thu, 25 Dec 2025 20:04:17 +0000
Message-ID: <473479.rc2647243488@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645528445@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645528445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647243488
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -364,6 +364,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      slurmrestd = 328;

OK, I wasn't sure if requiring two different activations was acceptable. Since other modules work like this, I'll update this one to be the same.
