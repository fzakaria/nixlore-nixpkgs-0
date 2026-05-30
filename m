From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Sat, 30 May 2026 11:52:01 +0000
Message-ID: <503500.c4582740473@nixpkgs.nixlore.dev>
In-Reply-To: <503500@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#issuecomment-4582740473
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on my own derivation of Ghidra MCP for a bit now, and decided to check nixpkgs and just saw this PR!

If useful, feel free to look at or copy from my drv here: https://github.com/FlameFlag/nix-dotfiles/blob/c81cd6faba1b127c59d9bbb948a8204833a9133d/pkgs/ghidra-mcp-headless.nix

It packages the newer headless server + bridge setup, and I’ve been using it on both Darwin and Linux so far without issues
