From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Wed, 11 Feb 2026 22:09:31 +0000
Message-ID: <488508.rc2795765688@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2795765688
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

> Then people think this is a bug, open an issue and complain to the DE maintainer that things should either be clearly failing if they do not work on NixOS or just work.

I also know people who want to use this functionality and I have to tell them they have to patch systemd to get functionality that is usually available in systemd but we for some "usability" reason remove this legitimate functionality.

I'm not only saying it doesn't improve usability (as it removes features), but more importantly, usability is not a good enough reason to carry patches. However much you personally like it.
