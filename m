From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Tue, 22 Jul 2025 04:30:04 +0000
Message-ID: <427228.r3040912037@nixpkgs.nixlore.dev>
In-Reply-To: <427228@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#pullrequestreview-3040912037
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a bit better, but some of my feedback was not taken into account yet.

- The PR title which is still incorrect ((re)read [the commit convention part](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2FREADME.md))
- The python package you're introducing here is still using `pkgs`, and it is missing its entry in [the file containing all the python modules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix). Have a look at [all the other python modules](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules) to get some new ideas.
- There are 47 commits in this PR, there should only be 3, with a correct commit message ((re)read the [commit convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)). Here's an [example of correct PR](https://github.com/NixOS/nixpkgs/pull/422479).
- Please don't close this PR and recreate a new one, or else we will lose all the history and feedback. Instead you can use `git rebase` and `git push --force`.

Let us know if you need some help.
