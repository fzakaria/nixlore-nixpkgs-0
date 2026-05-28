From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Thu, 28 May 2026 22:15:10 +0000
Message-ID: <523139.rc3320972645@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3314828287@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3314828287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3320972645
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch b/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch
> @@ -1,57 +0,0 @@
> -From 9acd1ec8e6890c7f5d86a0dd6941ae3b8692ac9c Mon Sep 17 00:00:00 2001

Oh my god... Would you rather keep the version bump and mark it as broken on aarch64 linux or just go back to the extremely simple ASAN patch that this PR started out as?
