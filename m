From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: fix some component tests
Date: Fri, 06 Mar 2026 03:42:41 +0000
Message-ID: <497069.c4009347982@nixpkgs.nixlore.dev>
In-Reply-To: <497069@nixpkgs.nixlore.dev>
References: <497069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497069#issuecomment-4009347982
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497069`
Commit: `bb24bcd33dcdf3165e8fc7ea4e2ee1c3ebcc3db0`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- flexget
- flexget.dist

  :white_check_mark: 18 packages built:

- errbot
- errbot.dist
- python313Packages.pyqwikswitch
- python313Packages.pyqwikswitch.dist
- python313Packages.python-tado
- python313Packages.python-tado.dist
- python313Packages.python-telegram-bot
- python313Packages.python-telegram-bot.dist
- python314Packages.pyqwikswitch
- python314Packages.pyqwikswitch.dist
- python314Packages.python-tado
- python314Packages.python-tado.dist
- python314Packages.python-telegram-bot
- python314Packages.python-telegram-bot.dist
- tests.home-assistant-component-tests.qwikswitch
- tests.home-assistant-component-tests.tado
- tests.home-assistant-component-tests.telegram
- tests.home-assistant-component-tests.telegram_bot

---

Error logs: `x86_64-linux`

flexget
<pre>    def fix_patch_vcr():
&gt;       import vcr.stubs.httpx_stubs
E       ModuleNotFoundError: No module named &#x27;vcr.stubs.httpx_stubs&#x27;

/build/source/tests/notifiers/test_telegram.py:7: ModuleNotFoundError
__________ ERROR at setup of TestTelegramNotifier.test_chat_migrated ___________
[gw4] linux -- Python 3.13.12 /nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13

    @pytest.fixture
    def fix_patch_vcr():
&gt;       import vcr.stubs.httpx_stubs
E       ModuleNotFoundError: No module named &#x27;vcr.stubs.httpx_stubs&#x27;

/build/source/tests/notifiers/test_telegram.py:7: ModuleNotFoundError
=========================== short test summary info ============================
ERROR tests/notifiers/test_telegram.py::TestTelegramNotifier::test_chat_id - ModuleNotFoundError: No module named &#x27;vcr.stubs.httpx_stubs&#x27;
ERROR tests/notifiers/test_telegram.py::TestTelegramNotifier::test_send_image_as_photo - ModuleNotFoundError: No module named &#x27;vcr.stubs.httpx_stubs&#x27;
ERROR tests/notifiers/test_telegram.py::TestTelegramNotifier::test_send_image_as_document - ModuleNotFoundError: No module named &#x27;vcr.stubs.httpx_stubs&#x27;
ERROR tests/notifiers/test_telegram.py::TestTelegramNotifier::test_chat_migrated - ModuleNotFoundError: No module named &#x27;vcr.stubs.httpx_stubs&#x27;
================= 1241 passed, 17 skipped, 4 errors in 49.86s ==================</pre>
