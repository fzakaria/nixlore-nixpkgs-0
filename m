From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: programs do no appear in path on nix-darwin
Date: Thu, 02 Oct 2025 01:01:58 +0000
Message-ID: <447866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447866
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On macos, when building nix-darwin, it seems as though programs are not in the path. However, `nix-shell -p util-linux` does seem to have the appropriate path setup.

### Steps to reproduce

Nix config is here (for `onyx`). However, this is a long config so it might not be the best "steps to reproduce".

https://github.com/tennysontbardwell/public/blob/bf0af3f70ffc7662f13dcc2f8312342ebb92828f/dotfiles/nix/.config/nix/tools.nix#L200

```
/run/current-system/sw/bin
$ which renice
/usr/bin/renice

/run/current-system/sw/bin
$ which ul
/usr/bin/ul

/run/current-system/sw/bin
$ which ul
/usr/bin/ul
```

### Expected behaviour

I expect `which` to point to a nix path

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.6.2) 2.29.0`
 - nixpkgs: `/nix/store/lsdw9m87nam4syiycx607yjf1b8v9zir-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@numinit 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447866
