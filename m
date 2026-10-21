From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php: 8.3.35 -> 8.3.36, 8.4.26 -> 8.4.27, 8.5.11 -> 8.5.12
Date: Wed, 21 Oct 2026 14:08:12 +0000
Message-ID: <576853.c6318122817@nixpkgs.nixlore.dev>
In-Reply-To: <576853@nixpkgs.nixlore.dev>
References: <576853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576853#issuecomment-6318122817
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=====================================================================
TIME END 2026-10-21 14:06:21

=====================================================================
TEST RESULT SUMMARY
---------------------------------------------------------------------
Exts skipped    :     0
Exts tested     :    12
---------------------------------------------------------------------

Number of tests :   119               119
Tests skipped   :     0 (  0.0%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     3 (  2.5%) (  2.5%)
Expected fail   :     3 (  2.5%) (  2.5%)
Tests passed    :   113 ( 95.0%) ( 95.0%)
---------------------------------------------------------------------
Time taken      :     2 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
filter.default=encoded doesn't reach hard limit while parsing POST data [tests/oom_filter_default_encoded.phpt]
filter_input() doesn't reach hard limit [tests/oom_filter_input.phpt]
filter_input_array() doesn't reach hard limit [tests/oom_filter_input_array.phpt]
=====================================================================
make: *** [Makefile:140: test] Error 1
```

Tests are broken, currently debugging that.
