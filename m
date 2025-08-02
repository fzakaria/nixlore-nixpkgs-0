From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Sat, 02 Aug 2025 14:57:11 +0000
Message-ID: <427050.c3146551610@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3146551610
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @emilazy for looking further into this.
I've uniquely merged this because this particular PR is harmless by itself.
I agree wholeheartedly with your comments, and I'd like to add that it is a laudable goal to test the examples, but such a test should not be responsible for testing important properties, as you indicate.
In other words, the example wouldn't _be_ a test, but it is _non-test_ code that _has_ a test of its own.
For the test of an example, I believe the majority of the value is in just passing evaluation. So if I were in charge of ngipkgs, I'd be quite content with such a "one-liner" test, and anything extra would appreciated but not necessary.
