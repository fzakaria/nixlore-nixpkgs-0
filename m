From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: remove pytest-xdist due to hangs w/o sandbox
Date: Sat, 18 Apr 2026 21:34:57 +0000
Message-ID: <511212.c4274605000@nixpkgs.nixlore.dev>
In-Reply-To: <511212@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212#issuecomment-4274605000
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my machine this roughly doubles test time. Why not only remove it for darwin?

I'm basing that on upstream's dropping of pytest-xdist for their per-commit tests. They're smoke tests, granted, but it means there's a segment of tests that aren't being checked for failures under xdist.

If you would prefer this only apply to Darwin, I'm happy to make the change. Just let me know.
