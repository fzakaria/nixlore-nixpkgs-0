From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-telegram-bot: 22.5 -> 22.6
Date: Mon, 23 Feb 2026 00:03:02 +0000
Message-ID: <492926.c3941955562@nixpkgs.nixlore.dev>
In-Reply-To: <492926@nixpkgs.nixlore.dev>
References: <492926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492926#issuecomment-3941955562
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492926`
Commit: `526eb9c5c938b8c00755c24eda8bd80b344aff40`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.telegram_bot

  :white_check_mark: 9 packages built:

- errbot
- errbot.dist
- flexget
- flexget.dist
- python313Packages.python-telegram-bot
- python313Packages.python-telegram-bot.dist
- python314Packages.python-telegram-bot
- python314Packages.python-telegram-bot.dist
- tests.home-assistant-component-tests.telegram

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.telegram_bot
<pre>ERROR tests/components/telegram_bot/test_telegram_bot.py::test_send_message_multi_target[send_location-input8] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_deprecated_timeout_parameter[event0-automation.automation_0] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_deprecated_timeout_parameter[event1-script.mock_script] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_deprecated_timeout_parameter[None-call_service] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_no_custom_dir[no_custom_name] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_no_custom_dir[custom_name] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_custom_dir[no_custom_name_custom_dir] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_custom_dir[custom_name_custom_dir] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_directory_created_successfully - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_when_bot_failed_to_get_file - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_when_empty_file_path - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_when_error_when_downloading[RuntimeError] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_when_error_when_downloading[OSError] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_telegram_bot.py::test_download_file_when_error_when_downloading[TelegramError] - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_webhooks.py::test_set_webhooks_failed - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_webhooks.py::test_set_webhooks - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_webhooks.py::test_webhooks_update_invalid_json - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_webhooks.py::test_webhooks_unauthorized_network - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
ERROR tests/components/telegram_bot/test_webhooks.py::test_webhooks_deregister_failed - TypeError: AcceptedGiftTypes.__init__() missing 1 required positional argum...
============== 2 failed, 7 passed, 4 warnings, 87 errors in 2.97s ==============</pre>
