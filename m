From: "thelioncape" <thelioncape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.42.2 -> 0.43.0
Date: Sun, 28 Sep 2025 21:44:45 +0000
Message-ID: <446833.c3344289289@nixpkgs.nixlore.dev>
In-Reply-To: <446833@nixpkgs.nixlore.dev>
References: <446833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446833#issuecomment-3344289289
X-GitHub-Login: thelioncape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446833`
Commit: `bc117790f4458d085d80557554bffb7994e02cbf`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---

Error logs: `x86_64-linux`

kitty
<pre>    completions_dir = &#x27;/build/source/shell-integration/fish/vendor_completions.d&#x27;
    fish_prompt = &#x27;left&gt;&#x27;
    pty = &lt;kitty_tests.PTY object at 0x7fffd2ee6df0&gt;
    q = &#x27;XXX\nleft&gt;                                                                                                                                                                         &lt;right&#x27;
    right_prompt = &#x27;&lt;right&#x27;
    self = &lt;kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration&gt;
AssertionError: &quot;XXX\nwarning: fish could not read respon[476 chars]ight&quot; != &#x27;XXX\nleft&gt;                              [141 chars]ight&#x27;
  XXX
- warning: fish could not read response to primary device attribute query after waiting for 2 seconds. This is often due to a missing feature in your terminal. See &#x27;help terminal-com
- patibility&#x27; or &#x27;man fish-terminal-compatibility&#x27;. This fish process will no longer wait for outstanding queries, which disables some optional features.
  left&gt;                                                                                                                                                                         &lt;right

----------------------------------------------------------------------
Ran 157 tests in 15.225s

FAILED (failures=2, skipped=2)
All Go tests succeeded, ran in 15.5 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
