From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix runtime dependencies
Date: Sat, 21 Feb 2026 10:27:50 +0000
Message-ID: <492624.c3938573719@nixpkgs.nixlore.dev>
In-Reply-To: <492624@nixpkgs.nixlore.dev>
References: <492624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492624#issuecomment-3938573719
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, but why did I see `xdg-settings` beeing invoked? 

So you are saying xdg-utils might already be in the closure? 
AFaik: jail.nix adds all runtime deps in the nix store to the jail (bwrap). Apparently it was not there ... 🤷
