From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-26.05]_webkitgtk=5F6=5F0:_2.5?= =?utf-8?q?2.5_=E2=86=92_2.52.6?=
Date: Thu, 20 Aug 2026 16:40:01 +0000
Message-ID: <554612.r4985187836@nixpkgs.nixlore.dev>
In-Reply-To: <554612@nixpkgs.nixlore.dev>
References: <554612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554612#pullrequestreview-4985187836
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that all of `webkitgtk_{6_0,4_1}` build on `x86_64-linux`
- Verified that `epiphany` (revdep of `webkitgtk_6_0`) and `devhelp` (revdep of `webkitgtk_4_1`) build on `x86_64-linux`
- Verified basic functionality of `epiphany` and `devhelp` on `x86_64-linux`

Out of curiosity, why was this PR retargeted to staging when https://github.com/NixOS/nixpkgs/pull/554338 was OK to go to master? 🤔

Reviewed-by: thunze <thunze@users.noreply.github.com>
