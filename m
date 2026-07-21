From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashunit: 0.40.0 -> 0.41.0
Date: Tue, 21 Jul 2026 15:51:45 +0000
Message-ID: <543029.c5036136743@nixpkgs.nixlore.dev>
In-Reply-To: <543029@nixpkgs.nixlore.dev>
References: <543029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543029#issuecomment-5036136743
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543029`
Commit: `5c98961f8440ddad1409c28f13f57c4618a64900`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bashunit

---

bashunit
<pre>
|1) tests/acceptance/bashunit_syntax_error_test.sh:8
|Bashunit when test file has syntax error    Expected &#x27;139&#x27;    to be exactly &#x27;1&#x27;    at tests/acceptance/bashunit_syntax_error_test.sh:8
|    Output:
|✗ Failed: Bashunit when test file has syntax error
|    Expected &#x27;139&#x27;
|    to be exactly &#x27;1&#x27;
|    at tests/acceptance/bashunit_syntax_error_test.sh:8
|
|    Source:
|    20: assert_contains &quot;failed&quot; &quot;$actual&quot;
|    21: assert_contains &quot;Error&quot; &quot;$actual&quot;
|    22: assert_general_error &quot;$(LC_ALL=C LANG=C ./bashunit \

Tests:      1136 passed, 20 skipped, 7 incomplete, 2 snapshot, 1 failed, 1166 total
Assertions: 1648 passed, 20 skipped, 8 incomplete, 2 snapshot, 1 failed, 1679 total

 Some tests failed
Time taken: 4m 26s
make: *** [Makefile:68: test] Error 1</pre>
