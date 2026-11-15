From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build cancelled for `firefox-devedition-unwrapped` on `aarch64-linux`
Date: Sun, 15 Nov 2026 22:59:26 +0000
Message-ID: <588788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588788
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the last ~3 weeks there were 4 builds cancelled

hydra-check output
```
$ hydra-check firefox-devedition-unwrapped
Build Status for nixpkgs.firefox-devedition-unwrapped.aarch64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.firefox-devedition-unwrapped.aarch64-linux
⏹ (Cancelled)  firefox-devedition-unwrapped-161.0b2  2026-11-15  https://hydra.nixos.org/build/353386331
⏹ (Cancelled)  firefox-devedition-unwrapped-161.0b2  2026-11-13  https://hydra.nixos.org/build/353185534
✔              firefox-devedition-unwrapped-160.0b1  2026-11-12  https://hydra.nixos.org/build/353062968
✔              firefox-devedition-unwrapped-160.0b1  2026-11-08  https://hydra.nixos.org/build/352581034
⏹ (Cancelled)  firefox-devedition-unwrapped-160.0b1  2026-11-07  https://hydra.nixos.org/build/352336795
✔              firefox-devedition-unwrapped-160.0b1  2026-11-07  https://hydra.nixos.org/build/352057158
⏹ (Cancelled)  firefox-devedition-unwrapped-160.0b1  2026-10-30  https://hydra.nixos.org/build/351577784
✔              firefox-devedition-unwrapped-159.0b1  2026-10-27  https://hydra.nixos.org/build/350805769
✔              firefox-devedition-unwrapped-159.0b1  2026-10-23  https://hydra.nixos.org/build/350353241
✔              firefox-devedition-unwrapped-159.0b1  2026-10-20  https://hydra.nixos.org/build/350019018

Links:
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.firefox-devedition-unwrapped.aarch64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.firefox-devedition-unwrapped.aarch64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.firefox-devedition-unwrapped.aarch64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: 52b3705f9a8d7c9d170b9cbf8f38eeaddc58100a
store_path: /nix/store/rs2ibj3ph6dhl85ln7df2lbdk8k958w7-source

input: stableBranch
type: Boolean
value: false
```
2 of the builds don't have any logs:
- 2026-11-07 https://hydra.nixos.org/build/352336795
- 2026-11-15 https://hydra.nixos.org/build/353386331

the other 2 don't tell me anything (might be a skill issue on my end):
- 2026-10-30 https://hydra.nixos.org/build/351577784
- 2026-11-13 https://hydra.nixos.org/build/353185534

I'm unsure whether this is intended (since they were cancelled instead of failing) or there's some issue

@NixOS/hydra-triage (I hope I'm mentioning the right team)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588788
