From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.18.0_=E2=86=92_0.19.1?=
Date: Sat, 10 Jan 2026 09:24:45 +0000
Message-ID: <478390.c3732246484@nixpkgs.nixlore.dev>
In-Reply-To: <478390@nixpkgs.nixlore.dev>
References: <478390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478390#issuecomment-3732246484
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried running nixpkgs-review-gha a couple times, but the ~300 rebuilds seems too much for it and it is unable to produce a report.

I'll try running locally, but that'll only cover one system. EDIT: running nixpkgs-review locally did highlight a few build failures, but it eventually caused the whole system to run out of memory and crash, so still no report generated.

This doesn't block merging for me, but it'd be nice to know whether reverse dependencies are broken by this update.
