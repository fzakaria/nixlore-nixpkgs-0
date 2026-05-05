From: "rcherrueau" <rcherrueau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.zenburn: wrong licence
Date: Tue, 05 May 2026 07:43:59 +0000
Message-ID: <516769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516769
X-GitHub-Login: rcherrueau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Zenburn is licensed under the GNU GPL, but the derivation in [generated.nix](https://github.com/NixOS/nixpkgs/blob/34af45f89cdc0a3d6185caa5bdd916f928d4d66b/pkgs/applications/editors/vim/plugins/generated.nix#L25814) incorrectly marks it as `unfree` instead.

### Steps to reproduce

Try to build `vimPlugins.zenburn` with `NIXPKGS_ALLOW_UNFREE` unset.

```bash
NIXPKGS_ALLOW_UNFREE= nix build nixpkgs#vimPlugins.zenburn
```

### Expected behaviour

The package should build.

### Screenshots

_No response_

### Relevant log output

```console
...
error: Refusing to evaluate package 'vimplugin-zenburn-2.29-unstable-2026-03-22' in /nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source/pkgs/applications/editors/vim/plugins/generated.nix:25804 because it has an unfree license (‘unfree’)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@khaneliman 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516769
