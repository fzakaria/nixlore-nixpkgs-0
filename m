From: "patrickjeremic" <patrickjeremic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solana-cli: build failure on x86_64-linux
Date: Fri, 20 Feb 2026 13:41:21 +0000
Message-ID: <492468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492468
X-GitHub-Login: patrickjeremic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The package fails to build with a compile error.

### Steps to reproduce

Try to run the `solana-cli` via
```
nix run nixpkgs#solana-cli
```

### Expected behaviour

It builds and displays the solana-cli help.

### Screenshots

_No response_

### Relevant log output

```console
$ nix run nixpkgs#solana-cli
error: Cannot build '/nix/store/cy4h94fgpvv5h7ihjsj6yj0s4jcxxbbf-solana-cli-2.3.13.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/3qmsckdmiyqcnixggivpvssfr1whqsps-solana-cli-2.3.13
       Last 25 log lines:
       >    |
       > help: remove these parentheses
       >    |
       > 20 -     /// the reserved bits.
       > 20 +     // the reserved bits
       >    |
       >
       >    Compiling solana-merkle-tree v2.3.13 (/build/source/merkle-tree)
       >    Compiling goauth v0.13.1
       >    Compiling hyper-proxy v0.9.1
       >    Compiling backoff v0.4.0
       >    Compiling chrono-humanize v0.2.3
       >    Compiling spin v0.9.8
       >    Compiling solana-cli-config v2.3.13 (/build/source/cli-config)
       >    Compiling solana-entry v2.3.13 (/build/source/entry)
       >    Compiling lazy-lru v0.1.3
       >    Compiling trees v0.4.2
       >    Compiling fs_extra v1.3.0
       >    Compiling unicase v2.6.0
       >    Compiling bstr v0.2.17
       >    Compiling aho-corasick v0.7.18
       >    Compiling unicode-bidi v0.3.13
       >    Compiling globset v0.4.8
       > error: could not compile `solana-accounts-db` (lib) due to 7 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/cy4h94fgpvv5h7ihjsj6yj0s4jcxxbbf-solana-cli-2.3.13.drv
```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20260218.6d41bc2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/j04rrzm49kf2cjp4im0qz9zd4x4agbq0-source`
```

### Notify maintainers

@0xnetfox @happysalada @aikooo7 @JacoMalan1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/492468
