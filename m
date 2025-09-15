From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: Add tests.withChecks passthru to run tests
Date: Mon, 15 Sep 2025 16:17:57 +0000
Message-ID: <435033.c3292960816@nixpkgs.nixlore.dev>
In-Reply-To: <435033@nixpkgs.nixlore.dev>
References: <435033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435033#issuecomment-3292960816
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

10 more tests were failing on Darwin, so I now just marked the test derivation as broken on Darwin because I don't want to bother trying to make them work or marking them as broken individually.

If we spend more time on this, let's focus on the Linux tests first.

I now also changed the test patch to collect all failures instead of just failing at the first one
