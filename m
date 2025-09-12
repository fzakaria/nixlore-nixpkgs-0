From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Fri, 12 Sep 2025 16:25:03 +0000
Message-ID: <438686.c3285955142@nixpkgs.nixlore.dev>
In-Reply-To: <438686@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#issuecomment-3285955142
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing that up, Emily @emilazy. Your position is nuanced and realistic. It's hard to hit all tradeoffs given what Nixpkgs is. The spectrum you outline from `with lib` (almost certainly not a bug, even it is it's pretty much fine) to `overrideAttrs` (brittle and better alternatives exists) to `pkgsCross` (few good alternatives, indicator of something substantially worse going on) is a good outline of the problem space in front of reviewers.

There's a real tone in your essay of despair at being able to find something that will cause both quick, effective reviews and merging and thorough, security-and-stability oriented review and merging. Is that what you meant to communicate emotionally or is there some nuance you'd lay on it?
