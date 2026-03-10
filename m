From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Tue, 10 Mar 2026 16:00:19 +0000
Message-ID: <496253.c4032603584@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-4032603584
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, what kind of tests are you thinking about?

Testing that enabled grammars are actually there and disabled ones are not. This is a big PR, this can be done later or maybe wait for an issue to happen. The neovim wrapper accepts some extra config which this wrapper doersn't accept yet.

> I feel that the implementation of the override API/design is not well designed enough.
> My current Nix language level is not sufficient to implement the design you and RossSmyth have in mind. Because of that, > I removed the override-API related code to keep this PR simpler and more focused.

I have not read previous reviews so sorry if my comments added to the mental burden. I understand it can be tough to work on a PR not knowing when/if it's going to be merged. I thought you were doing great and considering the interest there was a high chance it would get merged.

In the current state this PR hardly changes anything but can be seen as a preliminary work for future features and so I am ok to merge. mlyxshi can then recharge his/her batteries and hopefully someone can resume work on grammar selection (with a default respecting upstream).

NB: Something I noticed but not blocking is that the helix wrapper `meta.position` hints at `helix-unwrapped`.
