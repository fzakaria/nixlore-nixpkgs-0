From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs
Date: Sun, 12 Oct 2025 09:56:33 +0000
Message-ID: <451196.c3394116742@nixpkgs.nixlore.dev>
In-Reply-To: <451196@nixpkgs.nixlore.dev>
References: <451196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451196#issuecomment-3394116742
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know little of the `nix.settings.sandbox` option myself, other than it being enabled by default (see [this description](https://search.nixos.org/options?channel=unstable&show=nix.settings.sandbox)).

All I am looking for is a way to install `npm` on my machine, which is required by Neovim to install many of its plugins. I don't need nodejs functionality beyond that. I thought that adding `pkgs.nodejs` was the proper way, but if you have a better idea, I am open to suggestions?
