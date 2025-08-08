From: "zhangddjs" <zhangddjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama-0.11.3
Date: Fri, 08 Aug 2025 02:53:08 +0000
Message-ID: <431911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431911
X-GitHub-Login: zhangddjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nixpkg-unstable's ollama version is 0.10.0, which can built successfully
after change to nixos-unstable, ollama's 0.11.3 built failed

build comand:
`sudo darwin-rebuild switch --flake ~/.config/nix-config/nix-darwin`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
evaluation warning: Using `lib.generators.toPlist` without `escape = true` is deprecated
evaluation warning: Using `lib.generators.toPlist` without `escape = true` is deprecated
error: builder for '/nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv' failed with exit code 1;
       last 25 log lines:
       > r11     0x0
       > r12     0x38
       > r13     0x1160388a0
       > r14     0x1000002070486e1
       > r15     0x2070486e0
       > r16     0x148
       > r17     0x2080a0ac0
       > r18     0x0
       > r19     0x6
       > r20     0x103
       > r21     0x207030d60
       > r22     0x108e40000
       > r23     0xffffffffffffffff
       > r24     0x2046f7000
       > r25     0x200842000
       > r26     0x1a34455db
       > r27     0x108f0c810
       > r28     0x100a944dd
       > r29     0x16f5f4420
       > lr      0x19815d88c
       > sp      0x16f5f4400
       > pc      0x198124388
       > fault   0x198124388
       > FAIL github.com/ollama/ollama/ml/backend/ggml        0.399s
       > FAIL
       For full logs, run:
         nix log /nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv
error: 1 dependencies of derivation '/nix/store/kkc72yyhahhjp08c4mhbi3vndmz1kpn5-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mwbk4nj03138qfwvwarzw4hz616wr559-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c5jsh6pvfzcfbvymhk253c03h3vvj4ig-darwin-system-25.11.e04a388.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/201v6s1hyhfb4m6flp3gqiva1yy23dvj-source`


### Notify maintainers

@abysssol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431911
