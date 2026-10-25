From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afew: fix build
Date: Sun, 25 Oct 2026 12:15:54 +0000
Message-ID: <578744.c6397514644@nixpkgs.nixlore.dev>
In-Reply-To: <578744@nixpkgs.nixlore.dev>
References: <578744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578744#issuecomment-6397514644
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** The manpage build failure was caused by a `sphinxHook` array parsing bug, which has already been fixed in `staging` via #573479.

Note that this PR addresses two distinct issues for `afew`:
1. **Permanent fix:** Corrects the `--suffix PATH` wrapper configuration.
2. **Temporary workaround:** Manually builds the manpage to populate `$man` on `master` until #573479 reaches `master` from `staging`.

Therefore, this PR is still needed to fix the `--suffix PATH` issue and restore the build on `master` immediately.
