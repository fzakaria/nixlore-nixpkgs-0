From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk=5F6=5F0:_2.52.5_=E2=86=92_2.52.6?=
Date: Wed, 19 Aug 2026 17:09:30 +0000
Message-ID: <554338.r4974807087@nixpkgs.nixlore.dev>
In-Reply-To: <554338@nixpkgs.nixlore.dev>
References: <554338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554338#pullrequestreview-4974807087
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `webkitgtk_{6_0,4_1}` build on `x86_64-linux`
- Verified that `epiphany` (revdep of `webkitgtk_6_0`) and `devhelp` (revdep of `webkitgtk_4_1`) build on `x86_64-linux`
- Verified basic functionality of `epiphany` and `devhelp` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
