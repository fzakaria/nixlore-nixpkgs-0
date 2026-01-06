From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.5 -> 6.6
Date: Tue, 06 Jan 2026 17:21:15 +0000
Message-ID: <477454.r3631783685@nixpkgs.nixlore.dev>
In-Reply-To: <477454@nixpkgs.nixlore.dev>
References: <477454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477454#pullrequestreview-3631783685
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Remove gnuabielfv patch as upstream simplified their host pattern matching from explicit variants to `linux*gnu*` wildcard, which now covers `linux*gnuabielfv{1,2}` automatically.

Checked `pkgsCross.ppc64-elfv{1,2}.ncurses`, confirming that this part of the change works fine.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
