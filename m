From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Wed, 12 Nov 2025 19:04:08 +0000
Message-ID: <460725.c3523478039@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3523478039
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You say my nixpkgs is from July. I'm looking at my `flake.nix` and I see `nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1.0.tar.gz";`

https://flakehub.com/flake/NixOS/nixpkgs?view=usage tells me that to get the current unstable nixpkgs I should use `"https://flakehub.com/f/NixOS/nixpkgs/0.1"`.

When I first started using FlakeHub's nixpkgs channel the instructions were to use `"https://flakehub.com/f/NixOS/nixpkgs/0.1.0.tar.gz"`. Has that changed?
