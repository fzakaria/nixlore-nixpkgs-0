From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Tue, 29 Sep 2026 14:43:40 +0000
Message-ID: <539500.r5354219794@nixpkgs.nixlore.dev>
In-Reply-To: <539500@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#pullrequestreview-5354219794
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed `2c2686cbbed0` on `aarch64-darwin` (macOS 26.5.2). LGTM.

- `nix-instantiate --eval --strict lib/tests/misc.nix` passes
- Locally built VSCodium 1.126.04524 using `pkgs.vscodium.overrideAttrs { allowSubstitutes = false; }`, works
- Both helpers resolve to the installed bundle and preserve its `out` dependency context. Code signing works, and did graphical test as well.
- Dock test works too

Reviewed-by: siraben <siraben@users.noreply.github.com>
