From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: packaging cleanup
Date: Fri, 08 Aug 2025 22:19:32 +0000
Message-ID: <432010.r3102251017@nixpkgs.nixlore.dev>
In-Reply-To: <432010@nixpkgs.nixlore.dev>
References: <432010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432010#pullrequestreview-3102251017
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look great, thank you for this tidy-up!

Only the slightest nit: you have a typo in one of your commit messages, where "unneded" should be "unneeded".

I'm running a more complete stack of tests overnight, but `git.passthru.tests.withInstallCheck` and all the `fetchgit` tests have passed, so I think it's very unlikely the other `git*` packages or the buildbot-integration tests will find any other problems.

Reviewed-by: me-and <me-and@users.noreply.github.com>
