From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swiftlint: convert to finalAttrs, add linux support, tests and update script
Date: Wed, 15 Apr 2026 05:03:49 +0000
Message-ID: <510095.r4110909248@nixpkgs.nixlore.dev>
In-Reply-To: <510095@nixpkgs.nixlore.dev>
References: <510095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510095#pullrequestreview-4110909248
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome stuff ❤️ 

Update script worked fine.

----

> update: restricted passthru.tests.lint to Linux only as Darwin seems to have issues linting in CI ([logs](https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/24422366499))

Locally I needed to pass `--option sandbox false` to get the tests to pass, even relaxed wasn't enough. But I'm fine with this as the update bots will be running tests on Linux and we can always manually run those tests with sandbox off locally.

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
