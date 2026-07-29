From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 29 Jul 2026 17:19:53 +0000
Message-ID: <537429.c5121211823@nixpkgs.nixlore.dev>
In-Reply-To: <537429@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#issuecomment-5121211823
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A warning for the target triple could be a good idea. I doubt that `wasm32-wasi` will become possible to use for Wasi 1.0 due to too much risk of confusion with legacy use from p1 (either in Nixpkgs or more generally), but to try and avoid people accidentally stumbling into using p1 when they meant something else it's probably got value. That said, I don't think I'll implement it myself.
