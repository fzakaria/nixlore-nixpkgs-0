From: "air5551" <air5551@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: netbird-ui
Date: Sat, 01 Aug 2026 05:50:55 +0000
Message-ID: <547976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547976
X-GitHub-Login: air5551
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

 1. run nixos-rebuild switch --impure --flake .#
 2. Failure

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
substituteStream() in derivation netbird-client-0.76.0-wrapper-netbird: ERROR: pattern Exec=netbird-ui doesn't match anything in file '/nix/store/4cd9lrsw137amdlm6qpqcmdppnx7dxx7-netbird-ui-0.76.0/share/applications/netbird.desktop'
```
### Additional context

The Desktop entry looks like this
[Desktop Entry]
Name=Netbird
Exec=env WEBKIT_DISABLE_DMABUF_RENDERER=1 <-- This maybe the part the shell script is angry about -- netbird-ui
Icon=netbird
Type=Application
Terminal=false
Categories=Utility;
Keywords=netbird;
StartupWMClass=org.wails.netbird%

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.05 (Yarara), 26.05.20260731.5b4f72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/86byf0qaz7f0vgj7x4km4zc9q446skd0-source`

### Notify maintainers

@nazarewk @saturn745 @LoCrealloc
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547976
