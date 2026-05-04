From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oguri: drop
Date: Mon, 04 May 2026 13:39:45 +0000
Message-ID: <516495.r4220527420@nixpkgs.nixlore.dev>
In-Reply-To: <516495@nixpkgs.nixlore.dev>
References: <516495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516495#pullrequestreview-4220527420
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `oguri` is currently [broken on all platforms](https://hydra.nixos.org/eval/1825035?filter=oguri&compare=1825025&full=)
- Verified that attempting to build `oguri` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
