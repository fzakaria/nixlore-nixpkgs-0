From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Wed, 14 Jan 2026 12:55:26 +0000
Message-ID: <460890.c3749443271@nixpkgs.nixlore.dev>
In-Reply-To: <460890@nixpkgs.nixlore.dev>
References: <460890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460890#issuecomment-3749443271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as it can no longer be applied since the orjson upgraded to 3.11.4? ([502fa13](https://github.com/NixOS/nixpkgs/commit/502fa133fe563c8bb44ca834ed8178d008582741))

That's why it's better to apply patches unconditionally.
