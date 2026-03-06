From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: fix some component tests
Date: Fri, 06 Mar 2026 06:42:29 +0000
Message-ID: <497069.c4009917007@nixpkgs.nixlore.dev>
In-Reply-To: <497069@nixpkgs.nixlore.dev>
References: <497069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497069#issuecomment-4009917007
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant pins `python-telegram-bot` to `22.1`[^1]. I assume there was something in `22.6`[^2] that caused issues in Home Assistant?

[^1]: https://github.com/home-assistant/core/blob/6bc94a318a0cc28ed25693472047cf07f1191da3/homeassistant/components/telegram_bot/manifest.json#L12
[^2]: https://docs.python-telegram-bot.org/en/v22.6/changelog.html#id1
