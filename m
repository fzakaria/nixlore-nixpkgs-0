From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Mon, 06 Jul 2026 09:05:45 +0000
Message-ID: <538842.c4890987792@nixpkgs.nixlore.dev>
In-Reply-To: <538842@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#issuecomment-4890987792
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538842`
Commit: `0c384792461e7237a8df0c44e347b51edb64bf6b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- flyline

---

flyline
<pre>Test failed for Bash version: 3.2.57: No such file or directory (os error 2)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_bash_5_0 stdout ----
Testing Bash version: 5.0

thread &#x27;test_bash_5_0&#x27; (3966) panicked at tests/docker_integration_tests.rs:11:38:
Test failed for Bash version: 5.0: No such file or directory (os error 2)

failures:
    test_bash_3_2_57
    test_bash_4_4_18
    test_bash_4_4_rc1
    test_bash_5_0
    test_bash_5_3

test result: FAILED. 0 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test docker_integration_tests`</pre>
