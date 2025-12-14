From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.1-10193 -> 0.1-10339
Date: Sun, 14 Dec 2025 19:09:23 +0000
Message-ID: <470494.c3651840942@nixpkgs.nixlore.dev>
In-Reply-To: <470494@nixpkgs.nixlore.dev>
References: <470494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470494#issuecomment-3651840942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting changes:

- https://github.com/stenzek/duckstation/commit/843558a16c57329727c34d1eb06d929a962e2e7c

Wayland compat has been funneled into its own static function and activates when the `QT_QPA_PLATFORM` variable is set to `wayland` which forces the application into wayland only.


- https://github.com/stenzek/duckstation/commit/801114f4cf8c7b626006d03035e9d04111ae8396

SDL3 bump to 3.2.28, doesn't affect our build however.

- https://github.com/stenzek/duckstation/commit/df75127fc84e0d4f84da7480b8f272d79a1dd2a8

> Almost at the point of just forcing XWayland on everything except KDE.

I'm really reminded how upstream is incredibly user-hostile. Especially considering they think it's acceptable to force people into using appimages (insecure by design format) and their own package toolchain and also handling their bug tracker entirely on a Discord guild.
