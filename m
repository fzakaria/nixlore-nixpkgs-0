From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs: `startupWMClass` needs to be removed from `url-handler`, like upstream
Date: Mon, 12 Jan 2026 22:42:52 +0000
Message-ID: <479512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479512
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Having `StartupWMClass` in `code-url-handler.desktop` causes every `Visual Studio Code` instance to be named `Visual Studio Code - URL Handler` instead.

### Steps to reproduce

- Install `vscode-fhs`
- Launch
- Inspect window title

### Expected behaviour

Application window title is supposed to be 'Visual Studio Code'

### Screenshots

https://github.com/user-attachments/assets/54342214-f2db-49a4-85e7-283b8dd71ec9

### Relevant log output
```console

```
### Additional context

Upstream: https://github.com/microsoft/vscode/pull/63750/commits

Offending line: https://github.com/NixOS/nixpkgs/blob/d03088749a110d52a4739348f39a63f84bb0be14/pkgs/applications/editors/vscode/generic.nix#L211

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251228.9ef2612`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xhgq6c23wj99i1yb77vjb12i95dkbf30-source`
```
### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479512
