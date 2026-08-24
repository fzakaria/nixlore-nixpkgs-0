From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treefmt: and fmt SIGSEGV for package update textadept
Date: Mon, 24 Aug 2026 19:57:01 +0000
Message-ID: <555755.c5400568157@nixpkgs.nixlore.dev>
In-Reply-To: <555755@nixpkgs.nixlore.dev>
References: <555755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555755#issuecomment-5400568157
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I can't repro this on that exact branch.

I _think_ you might be hitting https://github.com/numtide/treefmt/pull/696 ? It has a fix but isn't in a release and the crash looks similar.

If you clear the treefmt cache it may go away, `rm ~/.cache/treefmt`
