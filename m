From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-unstable: init at 0.12.0-unstable-2026-06-11
Date: Sun, 14 Jun 2026 14:20:38 +0000
Message-ID: <531668.c4702021526@nixpkgs.nixlore.dev>
In-Reply-To: <531668@nixpkgs.nixlore.dev>
References: <531668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531668#issuecomment-4702021526
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @prusnak, do you mind if we add an unstable version of openocd in addition to the stable 0.12.0?
We need support for STM32N6 target in mlkem-native (see [this PR](https://github.com/pq-code-package/mlkem-native/pull/1547/)) and I would prefer not having to build it from source every time.
