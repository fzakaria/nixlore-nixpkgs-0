From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Fri, 15 Aug 2025 09:41:40 +0000
Message-ID: <433710.c3191111937@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3191111937
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what is this new lib.network?

Network library that was planned to be implemented as part of the "google summer of code" project. But after implementation I didn't see much activity in pull-requests (no reviews, suggestions, etc), and probably no one really needed it, so it wasn't fully merged and finished.

This happened because of some "political" nixpkgs stuff (that I haven't tried to understand), after which my mentor left the nixpkgs community.

P.S. My bad for not fixing blocking threads in cherry-picked commit. I'll take this as a lesson.
