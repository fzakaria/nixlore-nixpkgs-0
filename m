From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.42.2 -> 0.43.0
Date: Sun, 28 Sep 2025 07:21:13 +0000
Message-ID: <446833.c3342450017@nixpkgs.nixlore.dev>
In-Reply-To: <446833@nixpkgs.nixlore.dev>
References: <446833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446833#issuecomment-3342450017
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446833`
Commit: `bc117790f4458d085d80557554bffb7994e02cbf`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---

Error logs: `aarch64-darwin`

kitty
<pre>    msg = &#x27;The condition was not met&#x27;
    q = &lt;function SSHKitten.test_ssh_shell_integration.&lt;locals&gt;.&lt;lambda&gt; at 0x106a4d620&gt;
    self = &lt;kitty_tests.PTY object at 0x106a4d770&gt;
    timeout = 30
    timeout_msg = None
TimeoutError: Timed out after 30 seconds: The condition was not met. Screen contents as repr:
&#x27;UNTAR_DONE\n-bash-5.3$ echo &quot;$TERM=fruity&quot;\nxterm=fruity\n-bash-5.3$ \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n&#x27;
Screen contents:
UNTAR_DONE
-bash-5.3$ echo &quot;$TERM=fruity&quot;
xterm=fruity
-bash-5.3$

----------------------------------------------------------------------
Ran 152 tests in 89.911s

FAILED (errors=1, skipped=4)
All Go tests succeeded, ran in 90.7 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
