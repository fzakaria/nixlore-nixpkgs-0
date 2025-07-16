From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: couchdb3
Date: Wed, 16 Jul 2025 08:31:11 +0000
Message-ID: <425717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425717
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A couchdb3

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302374686

### Relevant log output

```console
this derivation will be built:
  /nix/store/1m46qsy8gph3rrjpzk4s8j0pxy4vs4yn-couchdb-3.5.0.drv
building '/nix/store/1m46qsy8gph3rrjpzk4s8j0pxy4vs4yn-couchdb-3.5.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/cvpq8k5nqy97syjlsx8ad77acgdswpg9-apache-couchdb-3.5.0.tar.gz
source root is apache-couchdb-3.5.0
setting SOURCE_DATE_EPOCH to timestamp 1746210203 of file "apache-couchdb-3.5.0/version.mk"
Running phase: patchPhase
substituteStream() in derivation couchdb-3.5.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/couch/rebar.config.script')
patching script interpreter paths in bin/rebar
bin/rebar: interpreter directive changed from "#!/usr/bin/env escript" to "/nix/store/3xrql68py2dvzknvi6h6izvmjrxg20zk-erlang-27.3.4.1/bin/escript"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -e"
configure flags: --spidermonkey-version=91
==> configuring couchdb in rel/couchdb.config
You have configured Apache CouchDB, time to relax. Relax.
Running phase: buildPhase
build flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash release
escript: Not an archive file
make: *** [Makefile:125: couch] Error 127
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250705.29e2900`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/0if5dcj3vd4887n2rfj3ja5jx0vfb282-source`

### Notify maintainers

@lostnet 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425717
