From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: 0.9.0 -> 0.9.1
Date: Wed, 22 Jul 2026 13:53:02 +0000
Message-ID: <540425.c5046834863@nixpkgs.nixlore.dev>
In-Reply-To: <540425@nixpkgs.nixlore.dev>
References: <540425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540425#issuecomment-5046834863
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @faukah @philocalyst
> 
> The `aarch64-linux` failure in the `nixpkgs-review` output is a local environment issue — the reviewer’s rustup installation is missing the `aarch64-unknown-linux-gnu` target (`Error: Target aarch64-unknown-linux-gnu does not exist`). This is not a package build failure.
> 
> The previous bump PR #537725 also did not test `aarch64-linux`, and `x86_64-linux` builds fine here. This is a straightforward patch-level update with updated `hash` and `cargoHash`.
> 
> Since this PR is labeled `merge-bot eligible`, could one of the maintainers please trigger the merge:
> 
> @NixOS/nixpkgs-merge-bot merge

Please do not copy-paste LLM slop into here. 

Tested on aarch64-linux, works.

@NixOS/nixpkgs-merge-bot merge
