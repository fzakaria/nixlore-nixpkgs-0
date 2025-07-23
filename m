From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Wed, 23 Jul 2025 15:28:13 +0000
Message-ID: <427427.c3109126030@nixpkgs.nixlore.dev>
In-Reply-To: <427427@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#issuecomment-3109126030
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427427`
Commit: `c5d0a4c8097ef7045a73eb468540e8ddb539023f`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- hydra-check

---

Also checked that it works as expected
```console
$ hydra-check git-annex
Build Status for git-annex.x86_64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/git-annex.x86_64-darwin
✖ (Failed)             git-annex-10.20250520  2025-07-18  https://hydra.nixos.org/build/303117807
✖ (Failed)             git-annex-10.20250520  2025-07-15  https://hydra.nixos.org/build/302537307
✔                      git-annex-10.20250416  2025-06-25  https://hydra.nixos.org/build/301207672
✔                      git-annex-10.20250416  2025-06-18  https://hydra.nixos.org/build/300325771
✔                      git-annex-10.20250416  2025-05-17  https://hydra.nixos.org/build/297290379
✔                      git-annex-10.20250320  2025-05-15  https://hydra.nixos.org/build/297108804
✖ (Dependency failed)  git-annex-10.20250320  2025-05-05  https://hydra.nixos.org/build/296294519
✔                      git-annex-10.20241202  2025-04-14  https://hydra.nixos.org/build/294737327
✔                      git-annex-10.20241202  2025-03-23  https://hydra.nixos.org/build/293150533
✔                      git-annex-10.20241202  2025-03-13  https://hydra.nixos.org/build/292064831

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/git-annex.x86_64-darwin/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/git-annex.x86_64-darwin/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/trunk/git-annex.x86_64-darwin/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: 61c0f513911459945e2cb8bf333dc849f1b976ff
store_path: /nix/store/nh69hr39m1jffrv1q0q449qg4wd4aff4-source

input: officialRelease
type: Boolean
value: false
```
