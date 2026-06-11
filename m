From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.2 -> 0.12.3
Date: Thu, 11 Jun 2026 17:00:18 +0000
Message-ID: <530655.c4682986757@nixpkgs.nixlore.dev>
In-Reply-To: <530655@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655#issuecomment-4682986757
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I really seem to need my extra list of tests to disable in order to get orgmode building...

Yep, let's add them back here before merging (so they get backported with this PR).

> Should we report the UI test problems to upstream? Kinda weird to me how they just accept the nondeterminisms in their test suite though...

They seem to be aware of it (see the comment above the `test-ci` task in their Makefile).
