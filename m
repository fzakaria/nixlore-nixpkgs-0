From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infer: init at 0.105.0
Date: Wed, 13 May 2026 16:00:47 +0000
Message-ID: <513418.r4283323760@nixpkgs.nixlore.dev>
In-Reply-To: <513418@nixpkgs.nixlore.dev>
References: <513418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513418#pullrequestreview-4283323760
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

Your code LGTM, but I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. Perhaps including a `flake.nix` file could work well?

Also, please split your commit so that the first commit adds you as maintainer, and the second commit adds the package.
