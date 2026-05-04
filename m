From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httperf: drop
Date: Mon, 04 May 2026 13:52:05 +0000
Message-ID: <516510.r4220616102@nixpkgs.nixlore.dev>
In-Reply-To: <516510@nixpkgs.nixlore.dev>
References: <516510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516510#pullrequestreview-4220616102
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `httperf` is currently [broken on all platforms](https://hydra.nixos.org/eval/1825035?filter=httperf&compare=1825025&full=)
- Verified that attempting to build `httperf` throws as expected
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
