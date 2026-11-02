From: "eduardz1" <eduardz1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: t3code: built-in browser reports missing Chrome libraries
Date: Mon, 02 Nov 2026 16:07:50 +0000
Message-ID: <582297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582297
X-GitHub-Login: eduardz1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The built-in browser cannot find its shared libraries. Specifically, in a reasoning summary we see:
```
html <html><body style="margin:0"><img style="width:100%;height:auto" src="/home/eduard/.t3/projects/mailstronaut/target/remote/account-logins-saved.png"></body></html>
width 728
{
  "error": {
    "_tag": "OrchestratorMcpFailure",
    "operation": "preview",
    "failureCount": 1,
    "message": "This host is missing libraries T3's browser needs (libglib-2.0.so.0, libgobject-2.0.so.0, libnspr4.so, libnss3.so, libnssutil3.so, libgio-2.0.so.0, libatk-1.0.so.0, libatk-bridge-2.0.so.0, libdbus-1.so.3, libX11.so.6, libXcomposite.so.1, libXdamage.so.1, libXext.so.6, libXfixes.so.3, libXrandr.so.2, libgbm.so.1, libexpat.so.1, libxcb.so.1, libxkbcommon.so.0, libudev.so.1, libasound.so.2, libatspi.so.0). Run `sudo env \"PATH=$PATH\" t3 browser setup` on the host to install them, then try again."
  }
}
```
### Steps to reproduce

1. Install `pkgs.t3code`
2. Run `t3 browser setup` or ask a model to preview something in the built-in browser

### Minimal reproducer
```nix

```
### Expected behaviour

The appropriate libraries are provided with the package.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@0x4bs3nt @iamanaws @qweered

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582297
