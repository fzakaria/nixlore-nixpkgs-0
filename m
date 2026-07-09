From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.20.1 -> 4.22.0
Date: Thu, 09 Jul 2026 16:39:10 +0000
Message-ID: <531384.r4664964364@nixpkgs.nixlore.dev>
In-Reply-To: <531384@nixpkgs.nixlore.dev>
References: <531384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531384#pullrequestreview-4664964364
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fails on building `qtkeychain` on `aarch64-darwin` for me, but the package LGTM. I'll either mark it as `broken` on darwin or fix the `qtkeychain` build in a separate PR.

Reviewed-by: Br1ght0ne <Br1ght0ne@users.noreply.github.com>
