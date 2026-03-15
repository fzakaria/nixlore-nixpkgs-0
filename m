From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: fix package test behavior for XFAILs
Date: Sun, 15 Mar 2026 23:35:37 +0000
Message-ID: <500186.c4064179605@nixpkgs.nixlore.dev>
In-Reply-To: <500186@nixpkgs.nixlore.dev>
References: <500186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500186#issuecomment-4064179605
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the improvement! I like most of the changes!

Right now, I actually *do* want to catch XFAILs, since many of them are because of nixpkgs right now. I am in the process of fixing this that so XFAILs are primarily because of the upstream Octave package instead in #494226.

You already did the extra step of only passing dependencies through to individual package tests, which was the feedback @NickCao gave me in https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-3969962384.

How would you feel about merging these 2 PRs together? That way we can fix the core issue (providing test-time dependencies). Then we can see what XFAILs are remaining and if a change to nixpkgs' test pass/fail script is needed?
