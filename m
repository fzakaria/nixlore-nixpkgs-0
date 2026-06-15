From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrobblex: init at 1.5.1
Date: Mon, 15 Jun 2026 05:45:05 +0000
Message-ID: <498179.r4494687053@nixpkgs.nixlore.dev>
In-Reply-To: <498179@nixpkgs.nixlore.dev>
References: <498179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498179#pullrequestreview-4494687053
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! Thanks for working on this.

The code looks good for the most part; I've left you just a few small comments. Please also split your PR into four commits: the first adding you as maintainer, the second adding the package, the third the module, the fourth the test.

Additionally, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being?
