From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: wrap with pinentry-curses for runtime PATH
Date: Tue, 16 Jun 2026 15:22:00 +0000
Message-ID: <525809.c4720405016@nixpkgs.nixlore.dev>
In-Reply-To: <525809@nixpkgs.nixlore.dev>
References: <525809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525809#issuecomment-4720405016
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This actually just warps around it, you can still change which pinentry you wanna use with rbw's settings or using HM. Without explicit setting or HM, rbw would fail just like in the pr description mentioned.

It also increases closure size for consumers that wouldn't need pinentry-curses. At the very least, the pinentry package should be specified as an override.

I don't think the executable is problematic as-is, as you can set the pinentry via `rbw config` even when running it standalone.
