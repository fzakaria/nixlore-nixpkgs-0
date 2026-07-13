From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: use nodejs-slim_22
Date: Mon, 13 Jul 2026 19:07:40 +0000
Message-ID: <541566.c4961605332@nixpkgs.nixlore.dev>
In-Reply-To: <541566@nixpkgs.nixlore.dev>
References: <541566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541566#issuecomment-4961605332
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @rhysmdnz as maintainer.

Without this it just crashes on:
```
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]: 2026-07-13 20:22:08 ERROR:main FATAL EXCEPTION
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]: 2026-07-13 20:22:08 ERROR:main TypeError: util.isDate is not a function
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]:     at /nix/store/75rn0d68hvmlrq3bzsbx3203b4l1jw8s-matrix-appservice-irc-4.0.0/node_modules/nedb/lib/datastore.js:271:113
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]:     at Array.forEach (<anonymous>)
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]:     at /nix/store/75rn0d68hvmlrq3bzsbx3203b4l1jw8s-matrix-appservice-irc-4.0.0/node_modules/nedb/lib/datastore.js:270:24
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]:     at fn (/nix/store/75rn0d68hvmlrq3bzsbx3203b4l1jw8s-matrix-appservice-irc-4.0.0/node_modules/nedb/node_modules/async/lib/async.js:582:34)
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]:     at Immediate.<anonymous> (/nix/store/75rn0d68hvmlrq3bzsbx3203b4l1jw8s-matrix-appservice-irc-4.0.0/node_modules/nedb/node_modules/async/lib/async.js:498:34)
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]:     at process.processImmediate (node:internal/timers:504:21)
Jul 13 20:22:08 vps06 matrix-appservice-irc[1927]: 2026-07-13 20:22:08 ERROR:main Terminating (exitcode=1)
```
