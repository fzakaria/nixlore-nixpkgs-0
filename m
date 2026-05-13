From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Wed, 13 May 2026 19:15:55 +0000
Message-ID: <513735.c4444449558@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#issuecomment-4444449558
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dzmitry-lahoda, thanks for opening this branch.

This branch is mixing a few different concepts, in particular the support for aarch64 vs adding the unsloth CLI.

The current version of `unsloth` does not ship the CLI for two reasons:
1. It was added after the initial packaging
2. Mostly because the CLI and the unsloth platform are under a different license

Packaging unsloth-cli separately from unsloth, while they are both sources from the same PyPI package, does not make much sense. Could you split the two topics in separate branches?
