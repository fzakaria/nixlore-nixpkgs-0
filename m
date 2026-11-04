From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Wed, 04 Nov 2026 01:42:07 +0000
Message-ID: <578540.c6620232701@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6620232701
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Ma27!

Yes it was an oversight on my part to undraft the other PR with debug enabled by default for tests. I dropped the second commit in https://github.com/NixOS/nixpkgs/pull/578939 Please take a look.

And yes, I think this PR _here_ also makes sense to merge, even if in the final assessment you probably didn't hit the timeout issue on a slow machine but the Xorg bug.
