From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rquickshare
Date: Sat, 06 Dec 2025 08:36:10 +0000
Message-ID: <468364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468364
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Set your nixos channel or nixpkgs flake input to [f61125a668a3](https://github.com/NixOS/nixpkgs/commit/f61125a668a320878494449750330ca58b78c557)
2. Try to build rquickshare

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/315670360

### Relevant log output

```console
error: Cannot build '/nix/store/00ca9l5wjnr6qp8yyvzn3pwcjmi8080j-rquickshare-0.11.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a0xiqyf1qx4byrfjkdgsxb78pxlgxs2j-rquickshare-0.11.5
       Last 25 log lines:
       > node_modules/.pnpm/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/extract-zip: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/node-gyp-build: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/node-gyp-build-test: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/node-gyp-build-optional: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from "#!/bin/sh" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh"
       > /build/source
       > Finished pnpmConfigHook
       > Running phase: buildPhase
       > Executing tauriBuildHook
       > /build/source/app/main/src-tauri /build/source
       > cargo-tauri.hook cargoFlags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
       > cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
       >         Info Looking up installed tauri packages to check mismatched versions...
       >        Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
       > tauri (v2.2.0) : @tauri-apps/api (v2.0.3)
       > tauri-plugin-shell (v2.2.0) : @tauri-apps/plugin-shell (v2.0.1)
       > tauri-plugin-autostart (v2.2.0) : @tauri-apps/plugin-autostart (v2.0.0)
       > tauri-plugin-store (v2.2.0) : @tauri-apps/plugin-store (v2.1.0)
       > tauri-plugin-dialog (v2.2.0) : @tauri-apps/plugin-dialog (v2.0.1)
       > tauri-plugin-notification (v2.2.0) : @tauri-apps/plugin-notification (v2.0.0)
       > tauri-plugin-clipboard-manager (v2.2.0) : @tauri-apps/plugin-clipboard-manager (v2.0.0)
       For full logs, run:
         nix log /nix/store/00ca9l5wjnr6qp8yyvzn3pwcjmi8080j-rquickshare-0.11.5.drv
error: Cannot build '/nix/store/zz0b62vwf9pm7iw1yf4nld66bx9zdss0-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/97qm0kd6wzgiav25z7ca2vkgcf9riwgc-home-manager-path
error: Cannot build '/nix/store/4zza4nlqvvfzxy5x2k3nz8x13kaw8ymd-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vka4rgq7d7xwa0f21hgkwvhjwffa84nv-home-manager-generation
error: Cannot build '/nix/store/zl643a0y6r4x4hi7cklxh4pzgzl6qdw5-unit-home-manager-jonathan.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/na4kqy909wz0kiixyvaf6skmlmig7924-unit-home-manager-jonathan.service
error: Cannot build '/nix/store/d0g1ad2xy4ifiw6rl6sbk0hr81yxjp99-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ckxbjgd5q4dxp9wmcwzv6fgg8vkjwzah-system-units
error: Cannot build '/nix/store/arca9xqi05wncjqq5k7m97vswqvf106p-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7bxrcy3l6vhcivm88iq5565zbybnma86-etc
error: Cannot build '/nix/store/5pqvw5fr4ww13wxxvkz17ah98y5vawxi-nixos-system-BerriJsInfinitybook-26.05.20251205.f61125a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a27j13irvcjpiq7ga3nfgk59hf8himqp-nixos-system-BerriJsInfinitybook-26.05.20251205.f61125a
```

### Additional context

_No response_

### System metadata

Unfortunately the build failure happened in the CI, so I can't produce that output.

### Notify maintainers

@PerchunPak  @luftmensch-luftmensch 

I guess, the maintainers section needs to be updated. It lists "perchun" which is not a valid GitHub user. It probably should be "PerchunPak" I guess.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468364
