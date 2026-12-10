From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spacetimedb
Date: Thu, 10 Dec 2026 11:35:25 +0000
Message-ID: <599504.c7584630919@nixpkgs.nixlore.dev>
In-Reply-To: <599504@nixpkgs.nixlore.dev>
References: <599504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599504#issuecomment-7584630919
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you share your `flake.nix`?

this is the command that fixed it
```
NIXPKGS_ALLOW_UNFREE=1 nix profile add github:NixOS/nixpkgs/nixpkgs-unstable#spacetimedb --impure
```
this one was causing issues (but somehow this same command ran on my laptop and ran fine)
```
NIXPKGS_ALLOW_UNFREE=1 nix profile add nixpkgs#spacetimedb --impure
```
