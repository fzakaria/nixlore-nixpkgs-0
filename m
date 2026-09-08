From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 08 Sep 2026 10:42:35 +0000
Message-ID: <552103.c5583889383@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5583889383
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

batch of changes!
- fix password visibility in process list (@plasmagoat)
- rename `post0_16` to `since0_16` (@eliasp)
- correct parameter ordering comment (@haylinmoore)
- fix accidental extra increment of the issue count (@haylinmoore)
- fix tonumber oversight (@haylinmoore)
- added module docs (@rajil @happysalada)
- removed `extraPlans` - the only thing it gives you that you can't get with `singletons`/`objects` is the `create`/`destroy` operations, which arent idempotent across reruns and we don't want to embed server IDs in nix code (if you want deletion, use reconciliation so it's idempotent)
- added `scope` option to objects and the validation for it
- improved the declaration for fallback admin & recovery mode (including having `stalwart.provision` automatically read it!)

force pushing at 03:45am is always good
