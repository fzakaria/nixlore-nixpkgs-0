From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Vesktop
Date: Sat, 03 Jan 2026 20:48:34 +0000
Message-ID: <476698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476698
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

`sudo nixos-rebuild switch`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/318346439

### Relevant log output

```console
warning: Git tree '/home/ulysses/nixos_i3_setup' is dirty
building the system configuration...
warning: Git tree '/home/ulysses/nixos_i3_setup' is dirty
these 14 derivations will be built:
  /nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv
  /nix/store/9jsbqwpy3y043n1svngq0lqkjg5j0c5j-system-path.drv
  /nix/store/0l6nwbfs50qa4c0dkv8rrwqb1vlnjvlv-dbus-1.drv
  /nix/store/nj8csx74nwd02higmhqmfh7x8iff7zqj-X-Restart-Triggers-dbus.drv
  /nix/store/ym3fkmi0c3662qkq6ijr1b2ndlkwf5h6-unit-dbus.service.drv
  /nix/store/3l6v79w903w8mcvx6njkaxyy15f641qq-user-units.drv
  /nix/store/5f6sls98gi2sckp4ndjbjmcjp97cv3jv-X-Restart-Triggers-polkit.drv
  /nix/store/f706gln4w68akbjzvnhs4mlbypzc859k-unit-polkit.service.drv
  /nix/store/m2lfpfwqml61q8vckc6aviplqa8xg50d-unit-accounts-daemon.service.drv
  /nix/store/zrz82g881a479fq3p286j5kz2skvnll9-unit-dbus.service.drv
  /nix/store/wz900npp6fsq9zc9m1y02s84d6j2plyl-system-units.drv
  /nix/store/h5kn4kbw0zg4i839hbydmm4kf6sr8bav-etc.drv
  /nix/store/hpvhhv7if6js6r3hisy4xgmjk10wry6y-activate.drv
  /nix/store/1r0m1grhqkgxphlf8qhhj46q9q8ya0j1-nixos-system-Azrael-26.05.20260102.fb7944c.drv
building '/nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv'...
error: Cannot build '/nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nvq6gp3cl39x2vrjsygqic687jif4a64-vesktop-1.6.3
       Last 25 log lines:
       > node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
       > node_modules/url-join/bin/changelog: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
       > node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
       > Finished pnpmConfigHook
       > Running phase: buildPhase
       >
       > > vesktop@1.6.3 build /build/source
       > > tsx scripts/build/build.mts
       >
       > Using prebuilt libvesktop binaries. Run `pnpm buildLibVesktop` and build again to build from source - see README.md for more details
       >   • electron-builder  version=26.0.12 os=6.16.12-valve7
       >   • loaded configuration  file=package.json ("build" field)
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • executing @electron/rebuild  electronVersion=38.7.1 arch=x64 buildFromSource=false appDir=./
       >   • installing native dependencies  arch=x64
       >   • completed installing native dependencies
       >   • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist/linux-unpacked
       >   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron expectedFile=electron-v38.7.1-linux-x64.zip
       >   • copying Electron  source=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron destination=/build/source/dist/linux-unpacked
       > (node:664) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
       > (Use `node --trace-deprecation ...` to show where the warning was created)
       >   • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
       > Please see https://electron.build/publish
       >   • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
       >   ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
       For full logs, run:
         nix log /nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv
error: Cannot build '/nix/store/9jsbqwpy3y043n1svngq0lqkjg5j0c5j-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dl5ya8p382c7jwfc84ziiw38qwdhd0hx-system-path
error: Cannot build '/nix/store/1r0m1grhqkgxphlf8qhhj46q9q8ya0j1-nixos-system-Azrael-26.05.20260102.fb7944c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4d18nnanqj884hmc3kz7jarw0qbifhjz-nixos-system-Azrael-26.05.20260102.fb7944c
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths './#nixosConfigurations."Azrael".config.system.build.toplevel' --no-link --impure' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.12-valve7, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`
```

### Notify maintainers


@getchoo @Scrumplex @vgskye @pluiedev 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/476698
