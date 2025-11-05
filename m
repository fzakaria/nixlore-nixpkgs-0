From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: use `systemdLibs` instead of `systemd`
Date: Wed, 05 Nov 2025 18:07:32 +0000
Message-ID: <458459.r3423642355@nixpkgs.nixlore.dev>
In-Reply-To: <458459@nixpkgs.nixlore.dev>
References: <458459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458459#pullrequestreview-3423642355
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cherry-picked the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/b3d51a0365f6695e7dd5cdf3e180604530ed33b4) and tested some of my printers.  `cups` called printer filters and backends as expected.  (I didn't really print, but checked that backends are invoked and data is delivered to them.)  Also the tests in `cups.tests` all build/pass.  All this happened on `x86_64-linux`.

I did not test any more functionality; I'm not sure if there is anything to test that might be closely connected to systemd.

However, from my perspective, this pull request looks good.

For reference, something similar recently happened to `tmux`: https://github.com/NixOS/nixpkgs/pull/457157

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
