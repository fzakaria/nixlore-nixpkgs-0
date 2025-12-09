From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teetty: init at 0.4.0
Date: Tue, 09 Dec 2025 00:57:07 +0000
Message-ID: <459579.r3554781412@nixpkgs.nixlore.dev>
In-Reply-To: <459579@nixpkgs.nixlore.dev>
References: <459579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459579#pullrequestreview-3554781412
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459579`
Commit: `05d30f8e43e09b65d84707fc94e1a3708b68a236`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- teetty

---

Error logs: `x86_64-linux`

teetty
<pre> right: Some(42)

---- test_basic_truncate stdout ----
[teetty/tests/test_basic.rs:67:5] &amp;stdout = &quot;teetty: No such file or directory (os error 2)\r\n&quot;
[teetty/tests/test_basic.rs:68:5] &amp;stderr = &quot;&quot;

thread &#x27;test_basic_truncate&#x27; (875) panicked at teetty/tests/test_basic.rs:69:5:
assertion `left == right` failed
  left: Some(1)
 right: Some(42)

failures:
    test_basic
    test_basic_truncate
    test_script_mode

test result: FAILED. 1 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `-p teetty --test test_basic`</pre>
