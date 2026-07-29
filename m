From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.17.0 -> 1.18.0
Date: Wed, 29 Jul 2026 16:56:55 +0000
Message-ID: <547128.c5120955262@nixpkgs.nixlore.dev>
In-Reply-To: <547128@nixpkgs.nixlore.dev>
References: <547128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547128#issuecomment-5120955262
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But that's another time this nix derivation need to exclude a tests from the test suites because it's introduce a new issues (this time gleam test want to be sure some files are supposed to be ignored from git).
> 
> This isn't a purely nix issue, and anybody trying to build gleam without the git repo would experience it. e.g. if you download https://github.com/gleam-lang/gleam/archive/refs/tags/v1.18.0.tar.gz it's not a git repo and would likely fail this same exact test. I considered filing a ticket upstream since it won't just affect nix builds, but I honestly didn't care enough.

Sadly this is not the position of the gleam core team https://github.com/gleam-lang/gleam/issues/6066
