From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Sun, 26 Apr 2026 11:34:12 +0000
Message-ID: <512118.r4176867027@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#pullrequestreview-4176867027
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: i'm really unsure whether we want this in nixpkgs.

1. plugins are on a per-vault basis, so how would one even use any plugins added here?

2. also, considering the state of vscode plugins in nixpks (it's bad afaik), i don't really think this is a good idea in the long run, i think something similar to the [nix-vscode-extensions project](https://github.com/nix-community/nix-vscode-extensions) would be better.
why should we add plugins into nixpkgs?
