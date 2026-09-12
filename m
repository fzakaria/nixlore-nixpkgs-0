From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 17:07:19 +0000
Message-ID: <559250.c5647392376@nixpkgs.nixlore.dev>
In-Reply-To: <559250@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#issuecomment-5647392376
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zinzilulo I do not run aarch64-darwin and so I cannot maintain it, but if you would like to maintain aarch64-darwin for this package I would welcome that. If you want to go that route I propose that you add aarch64-darwin in a follow-up PR in the interest of keeping PRs small and bc I can't develop/test it.

My hope was to include aarch64-darwin support in the initial PR so that it could merge as a complete change and avoid an additional review cycle. The changes needed for Darwin are relatively small and mostly limited to names and platform strings rather than Darwin-specific details. I’ve also already tested the resulting artifacts and functionality on Darwin.

That said, I agree that splitting it into a follow-up PR would make the scope of this PR more manageable. As for the current state of the PR, I’ve built the tests on aarch64-linux and tested both the compiler and REPL, so the packaging itself should be good to go.
