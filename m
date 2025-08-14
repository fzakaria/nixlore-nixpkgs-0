From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Thu, 14 Aug 2025 21:50:38 +0000
Message-ID: <433721.c3189961777@nixpkgs.nixlore.dev>
In-Reply-To: <433721@nixpkgs.nixlore.dev>
References: <433721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433721#issuecomment-3189961777
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbudd I recommend reading the wiki page about channel branches: https://wiki.nixos.org/wiki/Channel_branches

TL;DR (and somewhat simplifying): Basically all commits merged into `master` are then built by Hydra (the CI), and when that's done they get merged into `nixos-unstable`. The `-small` channels are quicker to update, with the tradeoff that not everything might be cached yet, so you might have to build more packages than usual.
