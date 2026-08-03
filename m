From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] python3Packages.gitpython: 3.1.50 -> 3.1.58
Date: Mon, 03 Aug 2026 14:29:12 +0000
Message-ID: <548820.c5167686821@nixpkgs.nixlore.dev>
In-Reply-To: <548820@nixpkgs.nixlore.dev>
References: <548820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548820#issuecomment-5167686821
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this even qualifies for direct merge to `release-26.05`. Or in the worse-case, I'd add it at least into the current `staging-next-26.05`.

Thanks. Could you wait a little before merging this? #548546 is still open, and upstream
 version 3.1.57 fixes it together with some other security advisories. I am testing a 3.1.57
 update for master now. If that update can land soon, we can avoid rebuilding the GitPython's reverse
 dependencies twice on 26.05. If that takes too long, this small 3.1.51 backport can still
 be merged as it is.
