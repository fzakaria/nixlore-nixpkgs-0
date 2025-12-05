From: "naomieow" <naomieow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Fri, 05 Dec 2025 16:30:43 +0000
Message-ID: <467929.rc2593266599@nixpkgs.nixlore.dev>
In-Reply-To: <467929.rc2593219390@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev> <467929.rc2593219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#discussion_r2593266599
X-GitHub-Login: naomieow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiru/0001-Remove-Windows-specific-dep.patch b/pkgs/by-name/sh/shiru/0001-Remove-Windows-specific-dep.patch
> @@ -0,0 +1,146 @@
> +From 57103351d1c10d6aea2432943a12e07b8b88b08a Mon Sep 17 00:00:00 2001
> +From: Naomi Roberts <mia@naomieow.xyz>

I made this patch for this pkg because the package was trying to download stuff during build and I'm not aware of another way of stopping it, though I could be missing something obvious.
