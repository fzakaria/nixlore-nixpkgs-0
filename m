From: "dbdr" <dbdr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypy3: withPackages fails for numpy
Date: Sun, 17 Aug 2025 15:16:17 +0000
Message-ID: <434497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434497
X-GitHub-Login: dbdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`pypy3.withPackages (ps: [ps.numpy])` fails to build.

### Steps to reproduce

```nix-shell --pure -p 'pypy3.withPackages (ps: [ps.numpy])'```

fails at this step:

```
/nix/store/qjjpd1310d6qi63pdmjigykcznfi3n4y-stdenv-linux/setup: line 1774: python: command not found
error: builder for '/nix/store/kv6nhzag5kyj67g2l92wmflcd186fp5c-meson-1.7.2.drv' failed with exit code 127;
```

### Expected behaviour

A version of pypy3 with numpy is built.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.805852.29e290002bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(dbdr): `""`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/nrfgfqpdc5rdx8dd4h7y60c3h0qi100y-nixos-25.05/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/434497
