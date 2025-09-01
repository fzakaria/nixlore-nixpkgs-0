From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate kmymoney and alkima to by-name
Date: Mon, 01 Sep 2025 19:01:13 +0000
Message-ID: <439244.r3174381286@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244#pullrequestreview-3174381286
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a nice clean-up!

Some questions:
* Is `kdePackages` documented anywhere? I can't find it in https://nixos.org/manual/nixpkgs/unstable
* Why the "treewide" in the PR title and in the commit message of 1d626ca62cd80271672301631db352035c7b0c5f? Just 3 files are being changed.

And a comment:
* Cool, I didn't know about the `tag` argument, yet. Should probably be documented in [the fetchFromGitLab section](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgitlab) of the Nixpkgs Manual. ([The fetchFromGitHub section](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub) does mention and recommend it.)
