From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.overriding: refactor and allow non-bool expected value
Date: Thu, 30 Oct 2025 12:58:03 +0000
Message-ID: <456848.r3399376465@nixpkgs.nixlore.dev>
In-Reply-To: <456848@nixpkgs.nixlore.dev>
References: <456848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456848#pullrequestreview-3399376465
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better! I had the same thought of "why isn't `expr` compared with `expected` like in other tests" when I looked at this test.

Some thoughts/ideas/suggestions below to discuss, but nothing blocking:
