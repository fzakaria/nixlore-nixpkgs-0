From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: use `installPhase` and `installCheckPhase`, customisable via `derivationArgs`
Date: Sun, 10 May 2026 05:52:54 +0000
Message-ID: <514080.r4258944742@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080#pullrequestreview-4258944742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more general comments:

- The 2nd commit's message has a typo: `chckPhase` v.s `checkPhase`.
- Besides the small `eval` v.s `runPhase` commit split suggested for the 2nd commit, it might be nice to split it to a commit that modifies the way this works, and another commit that simply adds many more tests - it is not clear at the moment which diff hunks are fixing tests for the new `installCheck` phase paradigm, and which diff hunks are simply new tests that are nice to have.
