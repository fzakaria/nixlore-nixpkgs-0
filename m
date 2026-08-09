From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rclone: 1.74.4 -> 1.75.0
Date: Sun, 09 Aug 2026 14:02:04 +0000
Message-ID: <549774.r4891550408@nixpkgs.nixlore.dev>
In-Reply-To: <549774@nixpkgs.nixlore.dev>
References: <549774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549774#pullrequestreview-4891550408
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the build failure is pre-existing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549774 --additional-package rclone.tests`
Commit: `75e3752362102d04e7631186a2ee48125889b646`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 14 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone (rclone.tests.librclone)
- ludusavi
- prometheus-restic-exporter
- python313Packages.rclone-python
- python314Packages.rclone-python
- rclone
- redu
- restic
- restic-browser
- restique

---

resticprofile
<pre>ok  	github.com/creativeprojects/resticprofile/util	0.022s
ok  	github.com/creativeprojects/resticprofile/util/collect	0.003s
--- FAIL: TestDurationDecoder (0.00s)
    --- FAIL: TestDurationDecoder/5 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;ns\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;ns&quot;})
            	Test:       	TestDurationDecoder/5
    --- FAIL: TestDurationDecoder/6 (0.00s)
        duration_test.go:70:
            	Error Trace:	/build/source/util/maybe/duration_test.go:70
            	Error:      	Not equal:
            	            	expected: *errors.errorString(&amp;errors.errorString{s:&quot;time: invalid duration \&quot;invalid\&quot;&quot;})
            	            	actual  : *time.parseDurationError(&amp;time.parseDurationError{message:&quot;invalid duration&quot;, value:&quot;invalid&quot;})
            	Test:       	TestDurationDecoder/6
FAIL
FAIL	github.com/creativeprojects/resticprofile/util/maybe	0.003s
FAIL</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
