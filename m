From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Wed, 05 Aug 2026 11:31:18 +0000
Message-ID: <542537.c5191175987@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5191175987
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542537`
Commit: `8bba026aecbd107f0df9452d83f501217db03bbe`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

  :white_check_mark: 1 package built:

- ioquake3

---

Error logs: `aarch64-darwin`

quake3arena
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/mdza0357r5fzpfpm20vzkw6c954a49nv-quake3-env/bin/ioquake3&#x27; because it does not exist
Backtrace:
7 assertExecutable /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
48 makeShellWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
41 makeWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
1823 genericBuild /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

quake3arena-hires
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/m15z81hbfl1l1fsdn6fr2bbqa9pc5zrc-quake3-env/bin/ioquake3&#x27; because it does not exist
Backtrace:
7 assertExecutable /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
48 makeShellWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
41 makeWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
1823 genericBuild /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

quake3demo
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/6d47yqmn1yzvwlghmyakglhlqbjxms4i-quake3-env/bin/ioquake3&#x27; because it does not exist
Backtrace:
7 assertExecutable /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
48 makeShellWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
41 makeWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
1823 genericBuild /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

quake3demo-hires
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/h6hr76kl1a10mi8vlq4xyklbr39nnkcd-quake3-env/bin/ioquake3&#x27; because it does not exist
Backtrace:
7 assertExecutable /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
48 makeShellWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
41 makeWrapper /nix/store/pk82kwd6azv18d1c5yg55plrqmz8mcpc-make-shell-wrapper-hook/nix-support/setup-hook
1823 genericBuild /nix/store/gdi7ks4mqz7kfgaikfj1ry6r94bvnwa7-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
