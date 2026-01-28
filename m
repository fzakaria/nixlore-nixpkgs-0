From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Wed, 28 Jan 2026 01:18:20 +0000
Message-ID: <474456.c3808416490@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3808416490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered I guess the only things that haven't been split are c292e7961e12ef92e9fc1b99f3f7b081c8edb263 and b3ce16e7405a09f6b79135e4ae8d93edb0324dde.

I think c292e7961e12ef92e9fc1b99f3f7b081c8edb263 should probably be split up to be one PR for package. That way, each packages' maintainers can decide how they'd like to remove their all-packages.nix override, and this doesn't block the other packages. Would you mind splitting this one up and making those PRs? (In case you didn't already know about it: `git add -p` is your friend :) )

b3ce16e7405a09f6b79135e4ae8d93edb0324dde should be its own PR too, I think. That one is easy, but I don't want to make the PR without reading the diff, and I don't want to read all that... :)
