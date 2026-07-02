From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qst: init at 0.10.0
Date: Thu, 02 Jul 2026 06:20:31 +0000
Message-ID: <537663.r4614980894@nixpkgs.nixlore.dev>
In-Reply-To: <537663@nixpkgs.nixlore.dev>
References: <537663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537663#pullrequestreview-4614980894
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

The code looks good for the most part; I've left you just one comment. However, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs :)
