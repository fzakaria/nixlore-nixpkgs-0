From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ical: 1.9.2 -> 1.10.0
Date: Mon, 30 Nov 2026 11:20:56 +0000
Message-ID: <595189.r6111234221@nixpkgs.nixlore.dev>
In-Reply-To: <595189@nixpkgs.nixlore.dev>
References: <595189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595189#pullrequestreview-6111234221
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

I think the `disabledTestPaths` section can be removed, the test passed.

Checks I did
- [x] Checked upstream, no breaking changes.
- [x] Diff is only version and hashes.
- [x] Package builds on x86_64 linux
- [x] `nixpkgs-review` was already run, all packages build successfully.
