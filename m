From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.treelib: fix build
Date: Sun, 31 Aug 2025 18:10:18 +0000
Message-ID: <438230.c3240314576@nixpkgs.nixlore.dev>
In-Reply-To: <438230@nixpkgs.nixlore.dev>
References: <438230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438230#issuecomment-3240314576
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything we can do about `fpointer` deprecation?

The warning is coming from upstream's tests testing their own deprecated function, and they didn't do anything to silence it either:

https://github.com/caesar0301/treelib/actions/runs/16250260503/job/45878937833#step:11:42

I can silence the warning if you think it is worth it.
