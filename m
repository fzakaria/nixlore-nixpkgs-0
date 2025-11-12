From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Wed, 12 Nov 2025 18:28:33 +0000
Message-ID: <460725.c3523358167@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3523358167
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's [my Home Manager/nix-darwin flake](https://github.com/worldofgeese/fleek-nix-darwin). Happy to share it!

I run `nix flake update --flake ~/.local/share/fleek/ && sudo nix run nix-darwin -- switch --flake ~/.local/share/fleek --impure` to upgrade.
