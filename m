From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Mon, 21 Jul 2025 20:52:49 +0000
Message-ID: <426629.c3098815920@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3098815920
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Except for `opensmalltalk-vm`, and as mentioned earlier all the `pkgsi686Linux` and everything related to the linux kernel in general - all done.

I didn't expect this to be easily possible at this stage, but I found solutions for `pkgsi686Linux` and the linux kernel as well and opened PRs (`opensmalltalk-vm`, too). If I didn't miss anything, **we should be able to enable these asserts on all platforms in CI** after all these PRs are merged.
