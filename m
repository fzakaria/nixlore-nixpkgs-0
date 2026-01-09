From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc966DebianBinary: fix evaling pname
Date: Fri, 09 Jan 2026 11:38:21 +0000
Message-ID: <478128.c3728553952@nixpkgs.nixlore.dev>
In-Reply-To: <478128@nixpkgs.nixlore.dev>
References: <478128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478128#issuecomment-3728553952
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To receive maintainer pings, you should probably add a codeowner entry for this file for you instead.

Oki: #478378

Also noticing that this doesn't build anymore, because Debian finally bumped their GHC to 9.10.3, and debian-ports doesn't seem to retain *any* old versions on there… Will add a backup src for now, and make a PR to bump to the new version when my hardware is free again.
