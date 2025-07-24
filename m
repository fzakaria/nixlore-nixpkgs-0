From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Thu, 24 Jul 2025 13:26:53 +0000
Message-ID: <427437.c3113479861@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3113479861
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the following:
- merged this PR
- merged master into staging-next
- merged staging-next into staging
- merged (master/staging) into haskell-updates
- merged the backport
- merged release-25.05 into staging-next-25.05
- merged staging-next-25.05 into staging-25.05

Each merge was done with the custom merge driver and then amended with another run of `treefmt` for incoming changes from the other branch.

All development branches are now formatted with nixfmt 1.0.0!
