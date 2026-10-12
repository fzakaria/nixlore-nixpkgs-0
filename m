From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plum-py: refactor and unbreak
Date: Mon, 12 Oct 2026 20:13:44 +0000
Message-ID: <573264.c6131845158@nixpkgs.nixlore.dev>
In-Reply-To: <573264@nixpkgs.nixlore.dev>
References: <573264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573264#issuecomment-6131845158
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly I am not sure if the package even works with python3.14 as it broken 18 tests

Well, just disabling the tests is not a solution if you're not sure the package works.

Please also check existing PRs before opening new ones: https://github.com/NixOS/nixpkgs/pull/572484

My plan was to disable on 3.14 for now and drop once we stop recursing into `python313Packages` (maybe there will even be a treewide?). ~~But if @dnr is fine with dropping, we could also do that now.~~ It turns out we cannot drop today due to reverse dependencies.
