From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: fix "No impure bin sh" patch
Date: Wed, 31 Dec 2025 19:33:40 +0000
Message-ID: <475699.rc2655811070@nixpkgs.nixlore.dev>
In-Reply-To: <475699.r3621338300@nixpkgs.nixlore.dev>
References: <475699@nixpkgs.nixlore.dev> <475699.r3621338300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475699#discussion_r2655811070
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0004-Fix-No-impure-bin-sh-patch.patch b/pkgs/development/tools/build-managers/gnumake/patches/0004-Fix-No-impure-bin-sh-patch.patch
> @@ -0,0 +1,38 @@
> +From 9bf6e7c6a4b457e8b68e012e3c7d9c82de523ec5 Mon Sep 17 00:00:00 2001

I think it'd be cleaner to modify the existing patch instead of adding another one.
