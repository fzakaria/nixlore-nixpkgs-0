From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: pin pnpm to v10
Date: Mon, 08 Jun 2026 22:03:18 +0000
Message-ID: <529495.c4653940336@nixpkgs.nixlore.dev>
In-Reply-To: <529495@nixpkgs.nixlore.dev>
References: <529495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529495#issuecomment-4653940336
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unpinning pnpm is generally not a good idea as pnpm breaks with major versions fairly frequently. Since upstreams often do not track pnpm as closely as nixpkgs, it is a good idea to pin to whatever upstream uses rather than unpinning.

Upstream uses version 8, so I guess I should pin it to pnpm 10?
https://github.com/Martichou/rquickshare/blob/378d8ae969941bee4bf60ad34ac9cf8bb7005eb7/.github/workflows/build.yml#L67
