From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratatouille: init at 0.90.0
Date: Mon, 17 Aug 2026 02:53:13 +0000
Message-ID: <548266.r4948078037@nixpkgs.nixlore.dev>
In-Reply-To: <548266@nixpkgs.nixlore.dev>
References: <548266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548266#pullrequestreview-4948078037
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

The derivation itself looks good for the most part; I've left you just a few small comments. However, unfortunately this package doesn't yet meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point that can't be confidently said. For this reason I will close this PR for the time being.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs :)

You are of course welcome to reopen this or make a new PR once the package grows more. Hope to see you here again!
