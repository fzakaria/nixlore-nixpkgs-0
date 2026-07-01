From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 18:47:10 +0000
Message-ID: <536700.c4859052933@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4859052933
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's fair, but I feel the current failures are only caught if the user reads the relevant parts of the log (which is thousands of lines long) and does not ignore them no? That's not silent but it's not very vocal either, I believe...

@kryzar If this happens to you after https://github.com/NixOS/nixpkgs/pull/537530, just upload the whole log somewhere and file a new nixpkgs issue with a link to the log pinging the Sage maintainers -- no need to read it. We're very interested in wasting as little CPU time as possible, and I'll happily disable flaky tests and file upstream bugs as I did in https://github.com/NixOS/nixpkgs/pull/537530.
