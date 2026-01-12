From: "deep4lpha" <deep4lpha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caido: Desktop entry uses AppRun
Date: Mon, 12 Jan 2026 20:50:23 +0000
Message-ID: <479482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479482
X-GitHub-Login: deep4lpha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When installing caido desktop entry is trying to execute `AppRun` instead of `caido`:

```ini
[Desktop Entry]
Name=Caido
Exec=AppRun --no-sandbox %U
Terminal=false
Type=Application
Icon=caido
StartupWMClass=Caido
X-AppImage-Version=0.53.1
Comment=Official desktop application for Caido
Categories=Network;
```

### Steps to reproduce

Install caido with `(caido.override { appVariants = [ "desktop" ]; })` (without the override no desktop entry will be installed).

### Expected behaviour

Exec should point to caido binary

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

these 5 paths will be fetched (0.69 MiB download, 10.02 MiB unpacked):
  /nix/store/s2k48fw3y698j4kcvmw0520m06ihv2z4-file-5.45
  /nix/store/axmfg44mziw9bngfj937li7c7l39x6w1-gnu-config-2024-01-01
  /nix/store/mkm3my2067305hdh7rzmi10npwr7y17f-gnumake-4.4.1
  /nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux
  /nix/store/9k7h0vvpnb8w4xcaypff4i76n1bsmwzz-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/axmfg44mziw9bngfj937li7c7l39x6w1-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/s2k48fw3y698j4kcvmw0520m06ihv2z4-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/mkm3my2067305hdh7rzmi10npwr7y17f-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9k7h0vvpnb8w4xcaypff4i76n1bsmwzz-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/n1k7lm072r5k3g6v6wb91d2q4sxcxddm-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/479482
