From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 19:21:42 +0000
Message-ID: <444049.c3309271908@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3309271908
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `graalvm-ce-musl` 24 does not build for `aarch64-linux`. I made PR #444088 to fix that build (disable a test of a `native-image` feature that is not supported on `aarch64-linux`) and I have cherry-picked that fix onto a rebased version of this branch and force-pushed once again.

At this point we are down to two issues (hopefully):

* `mvnd` build failure, see Issue #444069 
* possible out-of-memory build features that might have just been an issue with my VM used for nixpkgs-review.
