From: "mrdavidlaing" <mrdavidlaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.36.1 -> 1.37.0
Date: Mon, 15 Dec 2025 22:25:28 +0000
Message-ID: <469979.c3657866509@nixpkgs.nixlore.dev>
In-Reply-To: <469979@nixpkgs.nixlore.dev>
References: <469979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469979#issuecomment-3657866509
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @alyssais!

I'll squash the commits into a single commit following the format in CONTRIBUTING.md.

Regarding the aarch64-linux build failure - I see the ofborg check is still pending. Could you point me to the specific error you're seeing? The GitHub Actions checks show `Build / aarch64-linux: shell, docs` passed, and the ofborg `busybox, busybox.passthru.tests, docs, docs.passthru.tests on aarch64-linux` check shows as pending rather than failed.

I want to make sure I address the right issue before squashing and force-pushing. Once I can see the error, I'll fix it and squash the commits in one update.
