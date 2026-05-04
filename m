From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-raze: drop
Date: Mon, 04 May 2026 19:20:35 +0000
Message-ID: <516602.r4222817921@nixpkgs.nixlore.dev>
In-Reply-To: <516602@nixpkgs.nixlore.dev>
References: <516602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516602#pullrequestreview-4222817921
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `cargo-raze` is currently [broken on all platforms](https://hydra.nixos.org/eval/1825035?filter=cargo-raze&compare=1825025&full=)
- Verified that attempting to build `cargo-raze` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
