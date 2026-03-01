From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: 12.34 -> 12.36
Date: Sun, 01 Mar 2026 14:42:33 +0000
Message-ID: <495313.c3980121347@nixpkgs.nixlore.dev>
In-Reply-To: <495313@nixpkgs.nixlore.dev>
References: <495313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495313#issuecomment-3980121347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flacon` failure is unrelated:

```
Build Status for nixpkgs.flacon.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.flacon.x86_64-linux
✖ (Dependency failed)  flacon-12.0.0  2026-02-24  https://hydra.nixos.org/build/322111268
✔                      flacon-12.0.0  2026-02-17  https://hydra.nixos.org/build/321911906
✔                      flacon-12.0.0  2026-02-03  https://hydra.nixos.org/build/320833316
✔                      flacon-12.0.0  2026-01-30  https://hydra.nixos.org/build/320752272
✔                      flacon-12.0.0  2026-01-22  https://hydra.nixos.org/build/319710061
✔                      flacon-12.0.0  2026-01-22  https://hydra.nixos.org/build/319589041
✔                      flacon-12.0.0  2026-01-11  https://hydra.nixos.org/build/318793739
✔                      flacon-12.0.0  2026-01-02  https://hydra.nixos.org/build/318334335
✖ (Dependency failed)  flacon-12.0.0  2025-12-31  https://hydra.nixos.org/build/317835614
✔                      flacon-12.0.0  2025-12-24  https://hydra.nixos.org/build/317060162

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: 28b0c9a726c808030179c680756f9840172dc9d7
store_path: /nix/store/p2mrjkj1clw57gi2rm1h37nl4smv9qp4-source

input: stableBranch
type: Boolean
value: false
```
