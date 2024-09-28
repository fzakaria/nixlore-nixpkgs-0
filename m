From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 28 Sep 2024 18:59:54 +0000
Message-ID: <341215.rc1779737975@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.b8bf3436d622@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.b8bf3436d622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1779737975
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qubes-core-admin-client/0003-fix-do-not-crash-on-pool-with-no-volumes.patch b/pkgs/development/python-modules/qubes-core-admin-client/0003-fix-do-not-crash-on-pool-with-no-volumes.patch
> @@ -0,0 +1,25 @@
> +From 2448b386505af8540f21b0f81275f45776070f8c Mon Sep 17 00:00:00 2001
> +From: Yaroslav Bolyukin <iam@lach.pw>
> +Date: Sat, 14 Sep 2024 00:09:19 +0200
> +Subject: [PATCH 3/3] fix: do not crash on pool with no volumes

TODO: Submit upstream

This is not an issue on QubesOS, because in qubes you have OOTB setup, and pools are never empty.

This is not the case on NixOS, on Nix you need to install distributions after.
