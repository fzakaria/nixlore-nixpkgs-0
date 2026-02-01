From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal16: 3.18.13 -> 3.18.14
Date: Sun, 01 Feb 2026 02:49:29 +0000
Message-ID: <485814.c3830161210@nixpkgs.nixlore.dev>
In-Reply-To: <485814@nixpkgs.nixlore.dev>
References: <485814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485814#issuecomment-3830161210
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is my first contribution, so I may have messed up. I tried to follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/CONTRIBUTING.md) as much as I could.

I tried to run `nixpkgs-review` via the command [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/CONTRIBUTING.md#tested-compilation-of-all-pkgs-that-depend-on-this-change-using-nixpkgs-review), but my laptop crashed. Lmk if I should have something else.

Also seems a test was automatically run on build, but I wasn't sure which category it fell under, if any. Had the following output
```
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
collected 37 items

tests/test_colors.py ......                                              [ 16%]
tests/test_export.py ........                                            [ 37%]
tests/test_image.py ....                                                 [ 48%]
tests/test_sequences.py ....                                             [ 59%]
tests/test_util.py ...............                                       [100%]

============================== 37 passed in 0.21s ==============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/0x9rjbx11vy8c27x8ab47x491x3j5i60-pywal16-3.8.14
```
