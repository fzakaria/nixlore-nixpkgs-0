From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish on darwin
Date: Fri, 14 Nov 2025 03:09:37 +0000
Message-ID: <461406.c3530624968@nixpkgs.nixlore.dev>
In-Reply-To: <461406@nixpkgs.nixlore.dev>
References: <461406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461406#issuecomment-3530624968
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the relevant logs

Logs
```bash
fish> tests/pexpects/abbrs.py                                          FAILED     198 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/abbrs.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-iycrwkq5
fish> tests/checks/expansion.fish                                      PASSED     725 ms
fish> tests/checks/syntax-error-location.fish                          PASSED     371 ms
fish> tests/checks/__fish_macos_set_env.fish                           PASSED     836 ms
fish> tests/pexpects/autosuggest.py                                    FAILED     193 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/autosuggest.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-l2wjcexk
fish> tests/checks/export.fish                                         PASSED     674 ms
fish> tests/checks/test-posix.fish                                     PASSED     365 ms
fish> tests/checks/abbr.fish                                           PASSED     884 ms
fish> tests/pexpects/bind.py                                           FAILED     188 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/bind.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-pl6kbn94
fish> tests/checks/test.fish                                           PASSED     361 ms
fish> tests/checks/alias.fish                                          PASSED     828 ms
fish> tests/pexpects/bind_mode_events.py                               FAILED     183 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/bind_mode_events.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-1az6i0v2
fish> tests/checks/features-ampersand-nobg-in-token1.fish              PASSED     669 ms
fish> tests/checks/threads.fish                                        PASSED     341 ms
fish> tests/checks/andandoror.fish                                     PASSED     877 ms
fish> tests/checks/no-config.fish                                      PASSED     512 ms
fish> tests/pexpects/cancel_event.py                                   FAILED     177 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/cancel_event.py", line 3, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-w75t4hxp
fish> tests/checks/features-nocaret1.fish                              PASSED     666 ms
fish> tests/checks/time.fish                                           PASSED     353 ms
fish> tests/checks/andor.fish                                          PASSED     873 ms
fish> tests/checks/no-execute.fish                                     PASSED     536 ms
fish> tests/pexpects/commandline.py                                    FAILED     167 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/commandline.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc, control
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-x_7b_njt
fish> tests/checks/features-nocaret2.fish                              PASSED     664 ms
fish> tests/checks/tmux-abbr.fish                                      SKIPPED
fish> tests/checks/argparse.fish                                       PASSED     870 ms
fish> tests/pexpects/complete-group-order.py                           FAILED     163 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/complete-group-order.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-qnyjn841
fish> tests/checks/features-nocaret3.fish                              PASSED     660 ms
fish> tests/checks/tmux-autosuggestion-multiline-resizing-prompt.fish  SKIPPED
fish> tests/checks/autoload.fish                                       PASSED     806 ms
fish> tests/checks/not.fish                                            PASSED     530 ms
fish> tests/pexpects/complete.py                                       FAILED     159 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/complete.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc, control
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-5l8ajftn
fish> tests/checks/features-nocaret4.fish                              PASSED     657 ms
fish> tests/checks/tmux-autosuggestion-multiline-resizing-window.fish  SKIPPED
fish> tests/checks/bad-option.fish                                     PASSED     856 ms
fish> tests/checks/nuls.fish                                           PASSED     502 ms
fish> tests/pexpects/cursor_selection.py                               FAILED     155 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/cursor_selection.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-cxx2er99
fish> tests/checks/features-percent-self1.fish                         PASSED     654 ms
fish> tests/checks/tmux-autosuggestion-multiline.fish                  SKIPPED
fish> tests/checks/basic.fish                                          PASSED     854 ms
fish> tests/pexpects/disable_mouse.py                                  FAILED     151 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/disable_mouse.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-tu7fnuyt
fish> tests/checks/features-percent-self2.fish                         PASSED     651 ms
fish> tests/checks/tmux-autosuggestion.fish                            SKIPPED
fish> tests/checks/bg.fish                                             PASSED     848 ms
fish> tests/pexpects/eval-stack-overflow.py                            FAILED     148 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/eval-stack-overflow.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-0ezy3eh4
fish> tests/checks/features-qmark1.fish                                PASSED     648 ms
fish> tests/checks/tmux-bind.fish                                      SKIPPED
fish> tests/checks/pipestatus.fish                                     PASSED     516 ms
fish> tests/pexpects/exit_nohang.py                                    FAILED     144 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/exit_nohang.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-eg3jhifq
fish> tests/checks/features-qmark2.fish                                PASSED     645 ms
fish> tests/checks/tmux-bind2.fish                                     SKIPPED
fish> tests/checks/braces.fish                                         PASSED     840 ms
fish> tests/pexpects/fkr.py                                            FAILED     141 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/fkr.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-68gjvkks
fish> tests/checks/features-string-backslashes-off.fish                PASSED     642 ms
fish> tests/checks/tmux-commandline.fish                               SKIPPED
fish> tests/checks/broken-config.fish                                  PASSED     836 ms
fish> tests/pexpects/generic.py                                        FAILED     138 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/generic.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-i724pyo0
fish> tests/checks/features-string-backslashes.fish                    PASSED     639 ms
fish> tests/checks/tmux-complete.fish                                  SKIPPED
fish> tests/checks/build-info.fish                                     PASSED     780 ms
fish> tests/checks/print-help.fish                                     SKIPPED
fish> tests/pexpects/histfile.py                                       FAILED     134 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/histfile.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-mqyac8yd
fish> tests/checks/fg.fish                                             PASSED     679 ms
fish> tests/checks/tmux-complete2.fish                                 SKIPPED
fish> tests/checks/builtinbuiltin.fish                                 PASSED     829 ms
fish> tests/checks/printf.fish                                         PASSED     502 ms
fish> tests/pexpects/isatty.py                                         FAILED     131 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/isatty.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-lphckidu
fish> tests/checks/fish_add_path.fish                                  PASSED     633 ms
fish> tests/checks/tmux-empty-prompt.fish                              SKIPPED
fish> tests/checks/caller-exit.fish                                    PASSED     774 ms
fish> tests/checks/prompt.fish                                         PASSED     477 ms
fish> tests/pexpects/nullterm.py                                       FAILED     127 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/nullterm.py", line 3, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-krouye_g
fish> tests/checks/tmux-fish_config.fish                               SKIPPED
fish> tests/checks/caller-observer.fish                                PASSED     771 ms
fish> tests/checks/psub.fish                                           PASSED     494 ms
fish> tests/pexpects/pipeline.py                                       FAILED     124 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/pipeline.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-708d1nqi
fish> tests/checks/fish_delta.fish                                     PASSED     625 ms
fish> tests/checks/tmux-history-pager.fish                             SKIPPED
fish> tests/checks/random.fish                                         PASSED     490 ms
fish> tests/pexpects/postexec.py                                       FAILED     120 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/postexec.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-2adk8eks
fish> tests/checks/tmux-history-search.fish                            SKIPPED
fish> tests/checks/tmux-history-search2.fish                           SKIPPED
fish> tests/pexpects/torn_escapes.py                                   FAILED      94 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/torn_escapes.py", line 6, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-hmoj0cs6
fish> tests/pexpects/tty_ownership.py                                  FAILED      92 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/tty_ownership.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-oua0yvbu
fish> tests/pexpects/wildcard_tab.py                                   FAILED      82 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/wildcard_tab.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-p3t81g7f
fish> tests/pexpects/undo.py                                           FAILED      89 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/undo.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-6rx2hmcf
fish> tests/pexpects/wait.py                                           FAILED      86 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpects/wait.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-95568-2111979721/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-95568-2111979721/fishtest-root-s4_stoa7/fishtest-izdxu_lv
```
