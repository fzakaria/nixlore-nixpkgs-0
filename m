From: "i-can-not-program" <i-can-not-program@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: cannot use new nix CLI without flakes
Date: Wed, 13 Aug 2025 23:29:27 +0000
Message-ID: <433516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433516
X-GitHub-Login: i-can-not-program
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

nixos-rebuild-ng cannot build from file with `--flake`

### Steps to reproduce

1. `nixos-rebuild build --flake --file default.nix`

### Expected behaviour

It should use the new nix cli with the `--file` argument. Example: `nix build --file default.nix nixosConfigurations.default.config.system.build.toplevel`

### Screenshots

_No response_

### Relevant log output

```console
nixos-rebuild: error: --flake cannot be used with --file or --attr
```

### Additional context

The new nix3 CLI has a `--file` argument that could be used for this.
```
  · --file / -f file
    
    Interpret installables as attribute paths relative to the Nix expression
    stored in file. If file is the character -, then a Nix expression is read
    from standard input. Implies --impure.
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31pre20250712_b1245123`
 - channels(root): `""`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`

### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433516
