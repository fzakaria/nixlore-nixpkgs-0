From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.*: Drop unneeded NIX_CFLAGS_COMPILE usage
Date: Thu, 29 Jan 2026 14:23:43 +0000
Message-ID: <484933.c3818013839@nixpkgs.nixlore.dev>
In-Reply-To: <484933@nixpkgs.nixlore.dev>
References: <484933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484933#issuecomment-3818013839
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, the `_latest` and other misc. non-mainline failure with `digimend` is not a regression from this change.

Similarly, `_lqx` failure with `lttng-modules` is not a regression from this change.

All checked on `nixos-unstable` @ bfc1b8a4574108ceef22f02bafcf6611380c100d.
