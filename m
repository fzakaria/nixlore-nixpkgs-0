From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-gui: 1.98.5 -> 1.104.7
Date: Fri, 20 Nov 2026 23:52:26 +0000
Message-ID: <587925.c7053565167@nixpkgs.nixlore.dev>
In-Reply-To: <587925@nixpkgs.nixlore.dev>
References: <587925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587925#issuecomment-7053565167
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (works around a `bundleIdentifier` issue).
> 
> what issue is that?

It's broken on `master` today.

```
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#tailscale-gui
$ ./result/bin/tailscale
Tailscale/BundleIdentifiers.swift:47: Fatal error: The current bundleIdentifier is unknown to the registry
zsh: trace trap  ./result/bin/tailscale
```
