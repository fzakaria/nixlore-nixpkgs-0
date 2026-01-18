From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argononed: unstable-2022-03-25 -> 0.4.1-unstable-2025-12-26
Date: Sun, 18 Jan 2026 10:08:43 +0000
Message-ID: <481187.r3675370563@nixpkgs.nixlore.dev>
In-Reply-To: <481187@nixpkgs.nixlore.dev>
References: <481187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481187#pullrequestreview-3675370563
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It is preferable to add `env.NIX_CFLAGS_COMPILE = "-std=gnu17";` to the recipe instead of pinning GCC in these cases, see <https://github.com/NixOS/nixpkgs/issues/475479>.
