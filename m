From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: postgresql_17 (without sandbox)
Date: Sun, 05 Oct 2025 07:12:20 +0000
Message-ID: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

checkout recent staging branch:

```
git checkout b7516ddb2fa10be3e3e711634c76748ba1646e21
nix build ".#postgresql_17" --verbose
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix build ".#postgresql_17" --verbose
this derivation will be built:
  /nix/store/x8l5i34yws4jm9vi6nj1791xr3rjqr3g-postgresql-17.6.drv
building '/nix/store/x8l5i34yws4jm9vi6nj1791xr3rjqr3g-postgresql-17.6.drv'...
error: output '/nix/store/iaddlmk85rsykjpx54glm9vnzh66ixbw-postgresql-17.6-jit' is not allowed to refer to the following paths:
         /nix/store/02k5k9n7j04ckr0m8533zwkfvwp64gi3-clang-wrapper-20.1.8
         /nix/store/6fqij3sy1mlsnq1n679bzbl5bkqs7yvk-zlib-1.3.1-dev
         /nix/store/87m0bfli6f63fx1shw4sw59cjcqpvzb0-zstd-1.5.7-dev
         /nix/store/cn6yrlr63spymdnxf6m8gd9zkkxpcpas-krb5-1.22.1-dev
         /nix/store/cz9k6nhxjppa1kmyf5npd0g8l89xzilw-openssl-3.5.2-dev
         /nix/store/i94kq19cgv5c2phfj6gzkkl84pgs9pas-util-linux-minimal-2.41.1-dev
         /nix/store/pk1kxabxmwnr5d2gm778haqrsivkpp1j-systemd-minimal-libs-257.9-dev
         /nix/store/rrpmwmachqkv4cn5i0azqw8dqxyx9wrj-libxml2-2.14.6-dev
         /nix/store/sy2vbl9113xlz1w47jk5gx7rg8rk089p-llvm-20.1.8
         /nix/store/ys2c150xm8rfnwi15pkl6a3ic49xlb6g-lz4-1.10.0-dev
         /nix/store/zc7w3ii28j4kagmlznjdajf0nzd0z60a-icu4c-76.1-dev
```

### Additional context

_No response_

### System metadata

n/a

### Notify maintainers

@NixOS/postgres 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448752
