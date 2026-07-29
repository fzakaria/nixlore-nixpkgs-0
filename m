From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 29 Jul 2026 21:11:09 +0000
Message-ID: <471079.r4812947075@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#pullrequestreview-4812947075
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me and seems to work fine.

[There's a comment here](https://github.com/NixOS/nixpkgs/blob/0cfaf6be452abc059d891c7083f094eb1ade5f0b/pkgs/applications/editors/jupyter-kernels/r-ark/default.nix#L4) that indicates how to override jupyter to use the ark kernel, but it's unclear to me how to add R packages easily and there's no equivalent way to do something like: `nix shell --impure --expr 'with import <nixpkgs> {}; python3.withPackages(ps: with ps; [ requests jupyter ])'` for ark. So, I think adding a wrapper would make sense here.

Reviewed-by: detroyejr <detroyejr@users.noreply.github.com>
