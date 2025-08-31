From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Sun, 31 Aug 2025 13:52:22 +0000
Message-ID: <438558.r3171634585@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#pullrequestreview-3171634585
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I'd be great to have a test case for the fixed regression. Even if it is a deprecated/broken/buggy behaviour, a test would mean we notice if it unintentionally regresses again before the deprecation period is over.

I won't block on this, if you don't think it's worth the effort.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
