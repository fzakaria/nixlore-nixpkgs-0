From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-bin: drop
Date: Mon, 02 Mar 2026 15:25:06 +0000
Message-ID: <495837.c3985066053@nixpkgs.nixlore.dev>
In-Reply-To: <495837@nixpkgs.nixlore.dev>
References: <495837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495837#issuecomment-3985066053
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `warnAlias` is for renames, this is an actual change in the package imo

So, do you want to use `throw` instead?

---

I feel like there should be better documentation on how to properly rename/replace/drop packages and when to use no keyword like I did at first, or use `warnAlias` or `throw`.

For instance, I can't see any mention that `warnAlias` is limited to renames (or did I miss it?). It is also unclear when to use `throw`, I remember being asked to not use it in a previous PR (although the context might have been different), but there isn't a clear explanation on when to use it or not.

The only documented sections seem to be https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages and within https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix.
