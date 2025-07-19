From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchgit.dumb-http-signed-tag
Date: Sat, 19 Jul 2025 22:10:59 +0000
Message-ID: <426056.c3092598943@nixpkgs.nixlore.dev>
In-Reply-To: <426056@nixpkgs.nixlore.dev>
References: <426056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426056#issuecomment-3092598943
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test is now passing again, and https://git.scottworley.com/pub/git/pinch resolves. Nonetheless it may be worth setting up this test to be dependent on a domain that's either under the NixOS project's control, or at least move onto GitHub where, if GitHub goes down, this one test failing will be a relatively minor problem.
