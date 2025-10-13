From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] build(deps): bump cachix/install-nix-action from 31.7.0 to 31.8.0
Date: Mon, 13 Oct 2025 15:37:40 +0000
Message-ID: <451700.c3398032113@nixpkgs.nixlore.dev>
In-Reply-To: <451700@nixpkgs.nixlore.dev>
References: <451700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451700#issuecomment-3398032113
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now we need to update the pinned CI environment.

There is a PR open, but that waits on a fix that is currently in staging-next. So we will need a bit.

Also note: 2.32 doesn't make Eval faster this time - the opposite instead. Eval will be a tad slower than with 2.31.
