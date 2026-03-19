From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rust-based minecraft proxies
Date: Thu, 19 Mar 2026 14:49:07 +0000
Message-ID: <501025.r3975706198@nixpkgs.nixlore.dev>
In-Reply-To: <501025@nixpkgs.nixlore.dev>
References: <501025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501025#pullrequestreview-3975706198
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I’m pretty sure I can say LGTM to the `infrarust` package, but I can’t approve the `minecraft-rust-proxy` package yet.

Per our [new package guidance](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package), I have few concerns about the upstream maturity and expected usage of `minecraft-rust-proxy` (it’s a very new repo, limited history, unclear user base).

You could either:
- Split them into a separate PR so we can let `infrarust` go first and discuss `minecraft-rust-proxy` later in that PR
- Provide evidence of active upstream maintenance and expected usage for `minecraft-rust-proxy` package
