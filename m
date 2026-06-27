From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tradicted-trading-journal: init at 1.0.0
Date: Sat, 27 Jun 2026 23:52:26 +0000
Message-ID: <528742.r4586541359@nixpkgs.nixlore.dev>
In-Reply-To: <528742@nixpkgs.nixlore.dev>
References: <528742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528742#pullrequestreview-4586541359
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

The code looks good for the most part; I've left you just a few small comments. However, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. Perhaps including a `flake.nix` file could work well? The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs.
