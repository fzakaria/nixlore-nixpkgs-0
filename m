From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Mon, 27 Apr 2026 19:53:22 +0000
Message-ID: <512118.c4330007232@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#issuecomment-4330007232
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. plugins are on a per-vault basis, so how would one even use any plugins added here?

My thinking was for this to be used with the home-mamager module I wrote a while ago: https://github.com/nix-community/home-manager/blob/master/modules%2Fprograms%2Fobsidian.nix

> 2. also, considering the state of vscode plugins in nixpks (it's bad afaik), i don't really think this is a good idea in the long run, i think something similar to the [nix-vscode-extensions project](https://github.com/nix-community/nix-vscode-extensions) would be better.
> why should we add plugins into nixpkgs?

This is a fair point, however, we wouldn't be able to have automatic updates and an abstracted derivation function because Obsidian plugins/themes are too fragmented in their implementations. Hence this :)

I'd be open to making it a separate flake or managing them in NUR, though.
