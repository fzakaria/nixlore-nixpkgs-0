From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirty-equals: fix tests, modernize
Date: Wed, 26 Aug 2026 21:28:09 +0000
Message-ID: <545428.r5035226994@nixpkgs.nixlore.dev>
In-Reply-To: <545428@nixpkgs.nixlore.dev>
References: <545428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545428#pullrequestreview-5035226994
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This all looks good to me!

I do see a failure in the dependencies for `python315Packages.passthru.tests.pytest` now that the test is actually running. I don't think that needs to be fixed here, but it might be nice given the commit message that says it's fixing tests.

I'm not going to give an explicit "approve" given the test failure, but I also don't think fixing that is a blocker.
