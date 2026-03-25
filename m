From: "mahmoud-moursy" <mahmoud-moursy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cosmic-applets
Date: Wed, 25 Mar 2026 03:22:06 +0000
Message-ID: <503239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503239
X-GitHub-Login: mahmoud-moursy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try either setting COSMIC DE to enabled in the NixOS config, or just running `nix-shell -p cosmic-applets`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325044988

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/g6n9fbyk2yggnilnq8dllv75wmyb4npi-cosmic-settings-daemon-1.0.8
       Last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/kqw0j2nr3pmgjzy6kg836wi1bniscm0q-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/cosmic-settings-daemon-1.0.8-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
       > warning: /build/source/Cargo.toml: unused manifest key: dependencies.cosmic-theme.export
       > error: source `original-source-git-7` defines source https://github.com/pop-os/dbus-settings-bindings, but that source is already defined by `original-source-git-5`
       > note: Sources are not allowed to be defined multiple times.
       For full logs, run:
         nix log /nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv
error: Cannot build '/nix/store/5yhrqw8b3767c0lnmaf62wljxrlj4ppp-cosmic-settings-daemon-1.0.8_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/90nhbmqiapj4wl4pmki9vx7pfqljp4cd-cosmic-settings-daemon-1.0.8_fish-completions
error: Cannot build '/nix/store/rxq1yxvli3xgcqx9crc89b4x1058kkrp-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ga8jv8c2mm2z6yf8kb9p2h1ld3lxnrs0-man-paths
error: Cannot build '/nix/store/az4dk4z2mk9ijw9aa6mv4dvkfd89bifz-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rkdk1f40vi8ilymc4bj5b662ck8m3yh2-system-path
error: Cannot build '/nix/store/sbys5k7ysq1lqq7p0c92w39v85payjbz-nixos-system-moursy-nixos-26.05.20260321.6c9a78c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sz859aa0nzl8s0pwjzicfma4akpx66fa-nixos-system-moursy-nixos-26.05.20260321.6c9a78c
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths 'path:/etc/nixos#nixosConfigurations."moursy-nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, NixOS, 25.11 (Xantusia), 25.11.20260323.4590696`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/i2mnjncmkjkl0gd7jhvv6vlakvr9p9pm-source`

### Notify maintainers

@alyssais 
@nyabinary 
@HeitorAugustoLN 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503239
