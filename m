From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.19.0 -> 0.19.1
Date: Mon, 06 Jul 2026 00:58:29 +0000
Message-ID: <538664.c4888266434@nixpkgs.nixlore.dev>
In-Reply-To: <538664@nixpkgs.nixlore.dev>
References: <538664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538664#issuecomment-4888266434
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538664 --additional-package restic.tests`
Commit: `eefe5447b3219bb92f3733381ad81d9636442055`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 8 packages built:

- backrest
- deja-dup
- prometheus-restic-exporter
- redu
- restic
- restic-browser
- restic.tests.restic
- restique

---

resticprofile
<pre>ok      github.com/creativeprojects/resticprofile/util  0.025s
ok      github.com/creativeprojects/resticprofile/util/collect  0.009s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
                Error Trace:    /build/source/util/maybe/duration_test.go:70
                Error:          Not equal:
                                expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
                                actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
                Test:           TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
                Error Trace:    /build/source/util/maybe/duration_test.go:70
                Error:          Not equal:
                                expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
                                actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
                Test:           TestDurationDecoder/6
FAIL
FAIL    github.com/creativeprojects/resticprofile/util/maybe    0.004s
FAIL</pre>
