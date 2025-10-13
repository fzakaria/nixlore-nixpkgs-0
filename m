From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 13:09:30 +0000
Message-ID: <445672.r3331480996@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#pullrequestreview-3331480996
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went commit-by-commit and only did roughly the first half of commits. I think some of the things might be (partly) addressed later already.

Could you try to rebase the branch and make each commit atomic - so that later commits don't introduce changes to code that was only introduced earlier in the same PR, but code is immediately introduced in the way we actually want it? That should make reviewing a lot easier.
