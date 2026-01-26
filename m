From: "ogdenwebb" <ogdenwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.discover: fwupd should be optional dependency
Date: Mon, 26 Jan 2026 15:36:07 +0000
Message-ID: <484054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484054
X-GitHub-Login: ogdenwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I don't have fwupd service enabled, so Discover in KDE behaves pretty strange. It has noticeable lag in that case and throw an error at startup.

### Steps to reproduce

1. Do not enable fwupd (services.fwupd.enable = false)
2. Open Discover in KDE
3. See this message

### Expected behaviour

Discover should work without fwupd

### Screenshots

https://github.com/user-attachments/assets/beeef441-3458-44c4-9eb5-b2c1ee3a133f

### Relevant log output
```console
Jan 26 17:17:16 joy plasma-discover[6503]: Fwupd Error 2 GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.fwupd was not provided by any .service files
Jan 26 17:17:16 joy plasma-discover[6503]: Invalidated backend, deactivating "fwupd-backend"
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.77 MiB download, 10.26 MiB unpacked):
  /nix/store/s2k48fw3y698j4kcvmw0520m06ihv2z4-file-5.45
  /nix/store/axmfg44mziw9bngfj937li7c7l39x6w1-gnu-config-2024-01-01
  /nix/store/mkm3my2067305hdh7rzmi10npwr7y17f-gnumake-4.4.1
  /nix/store/3vs2fr2mazafcdwyza15bfhpmccx1k7z-patchelf-0.15.2
  /nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux
  /nix/store/9k7h0vvpnb8w4xcaypff4i76n1bsmwzz-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/axmfg44mziw9bngfj937li7c7l39x6w1-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/s2k48fw3y698j4kcvmw0520m06ihv2z4-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/mkm3my2067305hdh7rzmi10npwr7y17f-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3vs2fr2mazafcdwyza15bfhpmccx1k7z-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9k7h0vvpnb8w4xcaypff4i76n1bsmwzz-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484054
