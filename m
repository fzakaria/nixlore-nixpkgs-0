From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Sun, 16 Aug 2026 18:32:21 +0000
Message-ID: <531707.c5309018815@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#issuecomment-5309018815
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Going under this PR's direction essentially meas abandoning the possible dynamic switch PR #462034 intended to offer.

After aggressive optimisation and two days of effort, PR #462034 now out-performs this PR and provides a similar `fetchFromGitProvider` interface.

Still, this PR demonstrate how `fetchFromGitProvider` is derived from the original `fetchFromGitHub` implementation and would therefore be easier to review commit-by-commit.

Considering the complexity of PR #462034, let's land this PR first and rebase PR #462034 as a `fetchFromGitProvider` refactoring.

If the performance overhead of this PR is considered too much and PR #462034 more acceptable, I could also join the two feature branches and show how the `fetchFromGitProvider` implementation in PR #462034 is evolved from the original `fetchFromGitHub` implementation.

- #462034
