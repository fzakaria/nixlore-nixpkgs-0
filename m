From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: 13.2.1 -> 14.5.0
Date: Fri, 11 Sep 2026 01:26:52 +0000
Message-ID: <524641.c5627995648@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641#issuecomment-5627995648
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can test later if any extra changes are required although I don't believe this would be relevant for the nixpkgs package. Based on my understanding of the default stdenv, Harfbuzz is built with GCC.
> 
> Darwin uses llvm/clang by default. I can confirm this bump fixes `-A harfbuzz` build with llvm 23 on my aarch64-darwin as I tested with `git cherry-pick`

Thank you for clarifying. I'll have to wire up something to reproduce this on my linux hosts then.
