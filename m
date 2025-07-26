From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Recognise linux-gnuabielfv{1,2}
Date: Sat, 26 Jul 2025 09:46:31 +0000
Message-ID: <427495.c3121572460@nixpkgs.nixlore.dev>
In-Reply-To: <427495@nixpkgs.nixlore.dev>
References: <427495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427495#issuecomment-3121572460
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitted a report about this to upstream's ML, with a patch that fixes this written against their latest snapshot export: https://lists.gnu.org/archive/html/bug-ncurses/2025-07/msg00040.html

Latest snapshot has some new spots in need of patching that didn't exist in the 6.5 release, so I'll vendor a backported version of the patch without those hunks here.

Edit: Now included in v6_5_20250726: https://github.com/ThomasDickey/ncurses-snapshots/commit/4afb0e75dd368a9e26fa9f1292a709086782010e
