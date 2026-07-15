From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Wed, 15 Jul 2026 18:29:40 +0000
Message-ID: <539913.c4984015463@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4984015463
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that both `withLua = true` and `withLua = false` should build successfully.
It appears that `withLua = false` on aarch64-darwin fails to build for this PR. So while it fixes the `withLua = true` build, it potentially introduces a regression.
