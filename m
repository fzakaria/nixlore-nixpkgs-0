From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: wait for the askpass fallback prompt on the console
Date: Tue, 24 Nov 2026 07:05:44 +0000
Message-ID: <587955.c7124609781@nixpkgs.nixlore.dev>
In-Reply-To: <587955@nixpkgs.nixlore.dev>
References: <587955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587955#issuecomment-7124609781
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My change only touches `nixosTests.installer.clevisLuksAskpassFallback`. That means seven of these eight test failures cannot be attributed to my change. Timeouts in the logs suggest that the machine was overloaded during the test run.

True; I just ran all of them since it wasn't obvious from the immediate context which test name I'd need to run.

> @l0b0 , could you re-run just `nixpkgs-review pr 587955 --package nixosTests.installer.clevisLuksAskpassFallback`?

Doing that now, but the fact that it failed because of a timing issue seems to indicate that more timing adjustments are warranted. But since it passes when run alone (see below), my approval stands, and the timing issue can be fixed later.
