From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jj-fzf: missing files
Date: Wed, 29 Oct 2025 23:08:28 +0000
Message-ID: <456846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456846
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

This package only ships `jj-fzf` itself and seems to be missing all of the other files from the repo it depends on.

Running it produces this error message:

```bash
/nix/store/c2zghqfliria0c8rp88xdgx4n9125iyf-jj-fzf-0.33.0/bin/.jj-fzf-wrapped: line 8: /nix/store/c2zghqfliria0c8rp88xdgx4n9125iyf-jj-fzf-0.33.0/bin/preflight.sh: No such file or directory
```

### Steps to reproduce

Run `jj-fzf`

### Expected behaviour

`jj-fzf` starts

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(foo): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@bbigras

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456846
