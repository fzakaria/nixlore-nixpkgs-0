From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Sat, 20 Jun 2026 09:29:35 +0000
Message-ID: <527897.c4757165388@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-4757165388
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and I can't upgrade it to 2.9.2 either, since `t/goredo-executable-rel.t` fails for some reason that even `set -x` doesn't show:

```sh
+ test_description='Check that relative executable target through symlink is run'
+ . /nix/store/2s2psx0icqjddil1k99ry0ipp70di38i-sharness-1.2.0/share/sharness/sharness.sh
+ test -n
+ ARGZERO=./goredo-executable-rel.t
+ SHARNESS_VERSION=1.2.0
+ export SHARNESS_VERSION
+ : t
+ export SHARNESS_TEST_EXTENSION
+ dirname ./goredo-executable-rel.t
+ : .
+ cd .
+ pwd
+ SHARNESS_TEST_DIRECTORY=/build/goredo-2.9.2/t
+ export SHARNESS_TEST_DIRECTORY
+ : /nix/store/2s2psx0icqjddil1k99ry0ipp70di38i-sharness-1.2.0/share/sharness
+ export SHARNESS_TEST_SRCDIR
+ : /build/goredo-2.9.2/t
+ export SHARNESS_TEST_OUTDIR
+ '[' -z  ]
+ SHARNESS_ORIG_TERM=xterm-256color
+ export SHARNESS_ORIG_TERM
+ : /bin/sh
+ export SHELL_PATH
+ LANG=C
+ LC_ALL=C
+ PAGER=cat
+ TZ=UTC
+ EDITOR=:
+ export LANG LC_ALL PAGER TZ EDITOR
+ unset VISUAL CDPATH GREP_OPTIONS
+ '[' xxterm-256color '!=' xdumb ]
+ '[' -t 1 ]
+ test 0 -ne 0
+ test -n
+ :
+ export test_untraceable
+ test -n
+ test -n
+ TERM=dumb
+ export TERM
+ test -n 'Check that relative executable target through symlink is run'
+ test  '=' t
+ exec
+ exec
+ test  '=' t
+ test  '=' t
+ exec
+ BASH_XTRACEFD=4
^M./goredo-executable-rel.t .............. 1/?
not ok 1 - succeeds
^M                                              ^M./goredo-executable-rel.t .............. Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/1 subtests
```
