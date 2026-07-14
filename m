From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Tue, 14 Jul 2026 22:16:18 +0000
Message-ID: <539913.c4974499561@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4974499561
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, it did build for me on aarch64-darwin from the branch (not from master) with Lua enabled

`withLua` defaults to `false`, so I presume the build failure is without Lua enabled.
