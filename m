From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: direnv
Date: Fri, 24 Apr 2026 08:16:59 +0000
Message-ID: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build nixpkgs/nixpkgs-unstable#direnv` on aarch64-darwin.

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/326968804

### Relevant log output

```console
## Testing watch-dir ##
No watches by default
direnv: loading /nix/var/nix/builds/nix-21232-891535562/source/test/scenarios/watch-dir/.envrc
After eval, watches have changed
direnv: unloading
zsh ./test/direnv-test.zsh
```

### Additional context

Building current nixpkgs-unstable locally goes a bit further to:
```
## Testing watch-dir ##
No watches by default
direnv: loading /nix/var/nix/b/6f7pa7bm3pvzq2fawspxagiacj/source/test/scenarios/watch-dir/.envrc
After eval, watches have changed
direnv: unloading
zsh ./test/direnv-test.zsh
direnv: loading /nix/var/nix/b/6f7pa7bm3pvzq2fawspxagiacj/source/test/.envrc
## Testing base ##
Setting up
direnv: loading /nix/var/nix/b/6f7pa7bm3pvzq2fawspxagiacj/source/test/scenarios/base/.envrc
direnv: export +HELLO
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`

### Notify maintainers

@zimbatm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513019
