From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: patch to fix nix specific crash on startup
Date: Sun, 25 Jan 2026 23:34:30 +0000
Message-ID: <483506.c3797403628@nixpkgs.nixlore.dev>
In-Reply-To: <483506@nixpkgs.nixlore.dev>
References: <483506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483506#issuecomment-3797403628
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilforrest since this is your first contribution, some points. Don't forget to mark the tasks on the PR text that you have done (presumably, "Built on platform: x86_64-linux"; "Tested basic functionality of all binary files, usually in ./result/bin/"; "Ran nixpkgs-review on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)."; and "Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.") (at least the second last one, running nixpkgs-review, I did for you).

You can also add "Fixes #467610" to the text, so that when this gets merged it closes the issue. Thanks again for the fix!
