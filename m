From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Sun, 29 Nov 2026 01:52:24 +0000
Message-ID: <588469.c7249068546@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-7249068546
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien, done! I interpreted "take over" as "please remove me if you're willing to add yourself", so I did that. Happy to co-maintain with you if I misunderstood, though.

I've also upgraded scantpaper 4.0.5, which introduced some new test failures. It also lets us use their new `--fail-on-skip` mode, which means I've also cherry-picked @kpine's "scantpaper: improve test coverage by enabling DE locale tests" to get the full test suite passing.
