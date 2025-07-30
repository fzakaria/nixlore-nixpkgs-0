From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: silently fails to launch, possibly related to audio/pipewire
Date: Wed, 30 Jul 2025 16:42:22 +0000
Message-ID: <428434.c3137100603@nixpkgs.nixlore.dev>
In-Reply-To: <428434@nixpkgs.nixlore.dev>
References: <428434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428434#issuecomment-3137100603
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bit me too, right before a meeting (I've got to stop updating my system during work hours...)

To save time for anyone else coming here, run from the previous commit with:
```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/c74638883aabd10cdd020ca8dad0435aaf967a8f#zoom-us
```
