From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Mon, 05 Jan 2026 20:37:15 +0000
Message-ID: <477198.c3712003883@nixpkgs.nixlore.dev>
In-Reply-To: <477198@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198#issuecomment-3712003883
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to bump the plugins too, as they were referencing `openrgb.src`.

Currently, the 1.0rc2 plugins are pinning their openrgb submodule to 1.0rc1, and the build fails if we force them to build against rc2. For now, I've reverted back to just fetching the submodules.

I've built these, but I'm not familiar with actually running/using the plugins.
