From: "sheevy" <sheevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.2
Date: Wed, 18 Mar 2026 17:25:55 +0000
Message-ID: <501034.c4084292120@nixpkgs.nixlore.dev>
In-Reply-To: <501034@nixpkgs.nixlore.dev>
References: <501034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501034#issuecomment-4084292120
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hekazu Shall I add `passthru.updateScript = nix-update-script { };` to get [r-ryantm](https://wiki.nixos.org/wiki/R-ryantm) to update this package automatically? Will that work?

EDIT:
ok, I managed to locally run `nix-shell maintainers/scripts/update.nix --argstr package siomon` to replicate (hopefully) what the bot does. And it worked.
So I'll add that, to ease maintenance burden.

I would appreciate if you could re-approve after those changes
