From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Thu, 12 Feb 2026 05:28:14 +0000
Message-ID: <485380.c3888761096@nixpkgs.nixlore.dev>
In-Reply-To: <485380@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#issuecomment-3888761096
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's _probably_ an easy enough fix (adding `ncurses` to `LD_LIBRARY_PATH`) but you should also not feel the need to fix that in this PR if it becomes more complicated. `swift repl` is broken on Darwin anyway because we can't build a debugserver with the special entitlements it needs
