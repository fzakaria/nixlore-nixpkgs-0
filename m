From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zxcvbn: migrate to pyproject
Date: Sat, 13 Jun 2026 14:35:52 +0000
Message-ID: <531371.c4698818071@nixpkgs.nixlore.dev>
In-Reply-To: <531371@nixpkgs.nixlore.dev>
References: <531371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531371#issuecomment-4698818071
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already failing according to hydra:
[![](https://hydra-banner.harinn.dev/build/331511167)](https://hydra.nixos.org/build/331511167)
[![](https://hydra-banner.harinn.dev/build/330333002)](https://hydra.nixos.org/build/330333002)

Also seems like `irrd` is flaky:
## `nixpkgs-review` result for [#531371](https://github.com/NixOS/nixpkgs/pull/531371)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 531371 -p irrd`
Commit: [`787d6a89b8a8f262dc47531b2284cbc467dc9bbe`](https://github.com/NixOS/nixpkgs/commit/787d6a89b8a8f262dc47531b2284cbc467dc9bbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787d6a89b8a8f262dc47531b2284cbc467dc9bbe..pull/531371/head))
Merge: [`f733e8f777f0e038f8eb7e575857affffdad37f9`](https://github.com/NixOS/nixpkgs/commit/f733e8f777f0e038f8eb7e575857affffdad37f9)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27470140419

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- irrd
- irrd.dist (irrd.dist.dist)
