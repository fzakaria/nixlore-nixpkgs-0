From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 15 May 2026 02:29:49 +0000
Message-ID: <513735.c4456362677@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#issuecomment-4456362677
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @dzmitry-lahoda, thanks for opening this branch.
> 
> This branch is mixing a few different concepts, in particular the support for aarch64 vs adding the unsloth CLI.
> 
> The current version of `unsloth` does not ship the CLI for two reasons:
> 
> 1. It was added after the initial packaging
> 2. Mostly because the CLI and the unsloth platform are under a diffeyrent license
> 
> Packaging unsloth-cli separately from unsloth, while they are both sources from the same PyPI package, does not make much sense. Could you split the two topics in separate branches?

Just checking. 

Are you aware that policy of this repo allows PR consisting of several interconnected commits? As long as merged one after another they are DAG and that PRs are not squash on merge?

Not sure I understand licensing concerns btw.

Cli is added as separate package in latest in commit DAG, what is exactly problem here?

How action you named will improve ETA for CLI?

My PR goal was to run cli, appeared need add upstream DAG with working aarch64?

@hoh are you clear that in master you have packages which absolutely broken on darwin aarch64(and darwin in general) and yet not gated to be linux only? so this PR lifts from nothing to something at least buildable.
