From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {kicad, timeshift}: use `util-linuxMinimal`, refactor, cleanup
Date: Wed, 03 Sep 2025 20:45:03 +0000
Message-ID: <439857.rc2320150341@nixpkgs.nixlore.dev>
In-Reply-To: <439857.rc2319096128@nixpkgs.nixlore.dev>
References: <439857@nixpkgs.nixlore.dev> <439857.rc2319096128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439857#discussion_r2320150341
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -60,6 +59,7 @@
>    debug,
>    sanitizeAddress,
>    sanitizeThreads,
> +  ...

Fixed, thanks!
