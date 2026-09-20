From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Sun, 20 Sep 2026 20:38:19 +0000
Message-ID: <535029.c5752507121@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5752507121
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried with sandbox enabled and disabled

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535029`
Commit: `3a2ed80c90f6637e883d811222ff7919483186f5`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- deskflow

---

deskflow
<pre>[2026-09-20T20:36:37.539] DEBUG: checking key 91
[2026-09-20T20:36:37.539] DEBUG: checking key 92
[2026-09-20T20:36:37.539] DEBUG: checking key 94
[2026-09-20T20:36:37.539] DEBUG: checking key 95
[2026-09-20T20:36:37.539] DEBUG: checking key 97
FAIL!  : OSXKeyStateTests::fakePollCharWithModifier() &#x27;isKeyPressed(keyState, A_CHAR_BUTTON)&#x27; returned FALSE. ()
   Loc: [/nix/var/nix/builds/nix-60856-3618318725/source/src/unittests/platform/OSXKeyStateTests.cpp(105)]
PASS   : OSXKeyStateTests::cleanupTestCase()
Totals: 3 passed, 3 failed, 0 skipped, 0 blacklisted, 791ms
********* Finished testing of OSXKeyStateTests *********

91% tests passed, 2 tests failed out of 23

Total Test time (real) =   5.74 sec

The following tests FAILED:
         20 - OSXClipboardTests (Failed)
         21 - OSXKeyStateTests (Failed)
Errors while running CTest</pre>
