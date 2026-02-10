From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Tue, 10 Feb 2026 07:07:33 +0000
Message-ID: <488508.rc2786175408@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2786175408
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

As I said, I'm not opposed to removing the patch as long as we can still provide the same-ish behaviour -- having calls fail when they modify settings managed by NixOS. And I think we can do that, by pointing systemd to the /etc/static paths rather than the /etc paths. But that should happen in this PR or before this PR is merged.
