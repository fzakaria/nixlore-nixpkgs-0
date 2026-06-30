From: "drjgvqzr" <drjgvqzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: logseq
Date: Tue, 30 Jun 2026 12:10:21 +0000
Message-ID: <537025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537025
X-GitHub-Login: drjgvqzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Use latest version of unstable
Try to install logseq

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ electron-forge package

  m
  2mh
  e
  c
  k
  i
  n
  g
  y
  o
  u
  r
  s
  y
  s
  t
  e
  m

  3
  m
  9me
  c
  k
  i
  n
  g
  y
  o
  u
  r
  s
  y
  s
  t
  e
  m

  3
  m
  9m
    m
    mn
    a
    g
    e
    r
    v
    e
    r
    s
    i
    o
    n

  3
  m
  9m
    m
    ma
    g
    e
    r
    v
    e
    r
    s
    i
    o
    n

  3
  m
  9m
    m
    m a
    r
    n
    @
    1
    .
    2
    2
    .
    2
    2

  2
  m
  9me
  c
  k
  i
  n
  g
  y
  o
  u
  r
  s
  y
  s
  t
  e
  m
  
  [
  3
  2
  m
  ✔
  
  [
  3
  9m
  C
  h
  e
  c
  k
  i
  n
  g
  y
  o
  u
  r
  s
  y
  s
  t
  e
  m

  m
  2m
  c
  k
  a
  g
  e
  a
  p
  p
  l
  i
  c
  a
  t
  i
  o
  n

  m
  2m
  m
  2m a
  g
  i
  n
  g
  h
  o
  o
  k
  s

  m
  2m
  m
  2m
  m
  2m  i
  o
  n
```

### Additional context

It doesn't have a binary, so it builds from source. The build hangs on the following command:

/nix/store/scl9b1j2vsl07pp54ahy455232ka7bz5-nodejs-slim-24.16.0/bin/node /build/source/static/node_modules/@electron-forge/cli/dist/electron-forge-package.js
%~>

It has been running on my system for 12 hours. It also outputs some weird corrupted output when it hangs after the build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-xanmod1, NixOS, 26.11 (Zokor), 26.11pre1017464.567a49d1913c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fhzxfsn1qknfgp5kkx8d46cmc042gfj2-nixos/nixos`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/537025
