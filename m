From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 19:21:24 +0000
Message-ID: <437208.c3225440006@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225440006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could just set a relatively strict timeout and skip it on `staging`, right?

I'd rather not do that for multiple reasons, one of them being that there *will* be changes to the nixos-test-driver that will make their way through staging (no matter the other discussion herein) and it would be good to have these covered as well.

But maybe most of the changes about the test driver are actually about some of the packages involved, in which case using the pinned nixpkgs doesn't make sense.
