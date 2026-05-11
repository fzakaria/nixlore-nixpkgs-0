From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh-simple-abbreviations: init at v1.1.0
Date: Mon, 11 May 2026 17:01:55 +0000
Message-ID: <515631.r4265690235@nixpkgs.nixlore.dev>
In-Reply-To: <515631@nixpkgs.nixlore.dev>
References: <515631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515631#pullrequestreview-4265690235
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

Your code looks nearly ready; I've left just a few minor comments. Please squash your tweaks to the package into just a single commit creating it. (Your commit adding you as a maintainer should remain separate).

I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. You could include a flake.nix file to make it easier to install and track separately from nixpkgs.
