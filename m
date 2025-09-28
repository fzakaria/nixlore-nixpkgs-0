From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.0.8 -> 4.1.0
Date: Sun, 28 Sep 2025 11:47:12 +0000
Message-ID: <446758.c3343036140@nixpkgs.nixlore.dev>
In-Reply-To: <446758@nixpkgs.nixlore.dev>
References: <446758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446758#issuecomment-3343036140
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/7rxlrs63rm5ln66swa6c55rif0lfnw9f-fish-4.1.0.drv'...
building '/nix/store/25wxpgbdrygxck2r7pfpmwdbi9sqagh1-kitty-0.42.2.drv'...
note: keeping build directory '/tmp/nix-build-kitty-0.42.2.drv-0/build'
error: builder for '/nix/store/25wxpgbdrygxck2r7pfpmwdbi9sqagh1-kitty-0.42.2.drv' failed with exit code 2;
       last 25 log lines:
       > FAIL: test_fish_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_fish_integration)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/kitty/launcher/../../kitty_tests/shell_integration.py", line 203, in test_fish_integration
       >     self.ae(pty.screen_contents(), q)
       >     ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     completions_dir = '/build/source/shell-integration/fish/vendor_completions.d'
       >     fish_prompt = 'left>'
       >     pty = <kitty_tests.PTY object at 0x7fffe4124cb0>
       >     q = 'left>                                                                                                                                                                         <right'
       >     right_prompt = '<right'
       >     self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration>
       > AssertionError: "warning: fish could not read response to[471 chars]ight" != 'left>                                   [136 chars]ight'
       > - warning: fish could not read response to primary device attribute query after waiting for 2 seconds. This is often due to a missing feature in your terminal. See 'help terminal-com
       > - patibility' or 'man fish-terminal-compatibility'. This fish process will no longer wait for outstanding queries, which disables some optional features.
       >   left>                                                                                                                                                                         <right
       >
       >
       > ----------------------------------------------------------------------
       > Ran 156 tests in 11.423s
       >
       > FAILED (failures=2, skipped=2)
       > All Go tests succeeded, ran in 11.6 seconds
       > Error: Some tests failed!
       > make: *** [Makefile:16: test] Error 1
       For full logs, run:
         nix log /nix/store/25wxpgbdrygxck2r7pfpmwdbi9sqagh1-kitty-0.42.2.drv
```
