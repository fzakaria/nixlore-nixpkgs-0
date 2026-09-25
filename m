From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Fri, 25 Sep 2026 14:14:03 +0000
Message-ID: <559244.c5833864999@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5833864999
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not convinced we actually test enough to be confident that 0003-add-rootprefix-to-lookup-dir-paths.patch can be dropped. There's a lot of stuff in PREFIX "/lib/" and I'm very uncomfortable removing this patch on the basis that the existing tests pass. Someone needs to actually look through there to make sure there's nothing to break that we simply aren't testing yet.

I would like to see at least some pointers where to look for things that you assume might break. Otherwise this is an impossible bar to clear. I'm happy to run the version without this patch on my own machine. That plus our standard test suite should give us enough confidence to drop it.
