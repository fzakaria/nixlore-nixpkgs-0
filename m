From: "tjarratt" <tjarratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Wed, 19 Nov 2025 23:57:24 +0000
Message-ID: <462933.c3555121668@nixpkgs.nixlore.dev>
In-Reply-To: <462933@nixpkgs.nixlore.dev>
References: <462933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462933#issuecomment-3555121668
X-GitHub-Login: tjarratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm there must be something funky going on then -- I've tried building it a dozen+ times with various permutations and haven't seen it succeed yet.

@matteo-pacini I wonder if you've seen it passing locally because nix builds on darwin aren't fully sandboxed. I've seen nix builds on darwin be able to download resources from the internet whereas the same would fail on linux. I wonder in this case if you have a relevant node module installed globally, and that's what ends up getting linked against to build the extension 🤔
