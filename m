From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils
Date: Sat, 28 Feb 2026 20:31:53 +0000
Message-ID: <495290.c3977746921@nixpkgs.nixlore.dev>
In-Reply-To: <495290@nixpkgs.nixlore.dev>
References: <495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495290#issuecomment-3977746921
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also #487081.

>Seems like it's not yet rolled into a core utils release, and I doubt you'll agree to target a random git commit...

I'm not opposed to fetching that patch, but the problem is that if I do so, that will need to go through staging, which would take at least a couple weeks. That doesn't really help you, I assume. :)

Since the issue seems to be flakiness: Have you tried just building again (maybe a couple of times)?  Limiting `--max-jobs` and `--cores` to 1, just for coreutils, could be worth trying too.

Finally, this should be cached in `cache.nixos.org`. Is there something in your config that would prevent that from being used?
