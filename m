From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: migrate to typescript 7
Date: Sat, 12 Sep 2026 21:15:51 +0000
Message-ID: <560511.r5188101551@nixpkgs.nixlore.dev>
In-Reply-To: <560511@nixpkgs.nixlore.dev>
References: <560511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560511#pullrequestreview-5188101551
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `gnomeExtensions.pop-shell` builds on `x86_64-linux`
- Verified basic functionality of the extension on `x86_64-linux`

Build output diff:

```diff
--- /nix/store/lqswjjlwwq4jr928dd99aqggd3pisjgm-gnome-shell-extension-pop-shell-1.2.0-unstable-2026-03-31/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/utils.js	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/g262xpbsrjra5xfvhxizqphp35a7pzlb-gnome-shell-extension-pop-shell-1.2.0-unstable-2026-03-31/share/gnome-shell/extensions/pop-shell@system76.com/floating_exceptions/utils.js	1970-01-01 01:00:01.000000000 +0100
@@ -0,0 +1 @@
+"use strict";
```

Note that the extension currently throws an error due to a missing gtk3 typelib when trying to open _Menu → Floating Window Exceptions_, but that's not a regression.

Reviewed-by: thunze <thunze@users.noreply.github.com>
