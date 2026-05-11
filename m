From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt-cli: init at 0.1.9
Date: Mon, 11 May 2026 16:14:33 +0000
Message-ID: <494391.r4265330669@nixpkgs.nixlore.dev>
In-Reply-To: <494391@nixpkgs.nixlore.dev>
References: <494391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494391#pullrequestreview-4265330669
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

Your code looks mostly fine; I've left just a few quick comments. However, your commits are structured incorrectly. Please change them into two commits: the first titled `maintainers: add unvalley`, and the second titled `rt-cli: init at 0.1.9". 

Additionally, I am a bit concerned that this package might be too young to meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. You could include a flake.nix file to make it easier for Nix users to install the package.
