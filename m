From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hors: drop
Date: Mon, 04 May 2026 17:43:11 +0000
Message-ID: <516439.r4222176369@nixpkgs.nixlore.dev>
In-Reply-To: <516439@nixpkgs.nixlore.dev>
References: <516439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516439#pullrequestreview-4222176369
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `hors` is currently [broken on all platforms](https://hydra.nixos.org/eval/1825035?filter=hors&compare=1825025&full=)
- Verified that attempting to build `hors` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
