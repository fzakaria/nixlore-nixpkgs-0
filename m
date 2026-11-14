From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Sat, 14 Nov 2026 21:56:49 +0000
Message-ID: <588350.c6884809097@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#issuecomment-6884809097
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has

- gravitational/teleport#69974
- gravitational/teleport#69975

That fix would strip the LTO bitcode in teleport’s `Makefile`, which we don’t use since we build rdpClient with `buildRustPackage`. So we need our own fix anyway.
