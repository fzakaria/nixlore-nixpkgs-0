From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fmd-server
Date: Thu, 02 Apr 2026 11:50:03 +0000
Message-ID: <505992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505992
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Running `nix run nixpkgs#fmd-server serve` results in an error for the  `fmd-server-web-ui-pnpm-deps` subpackage.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325287787

### Relevant log output

```console
error: Cannot build '/nix/store/2z75q0v279wza5g6kaqc0n209kwq4spn-fmd-server-web-ui-pnpm-deps.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wdqpfcad9h501r7hipqnirpwf47f59cf-fmd-server-web-ui-pnpm-deps
       Last 2 log lines:
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run:
         nix log /nix/store/2z75q0v279wza5g6kaqc0n209kwq4spn-fmd-server-web-ui-pnpm-deps.drv
error: Cannot build '/nix/store/f5jmn5ixndkwfbnlgmqhgldjafgq571q-fmd-server-0.14.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/595rdha3zgznivz8s5ibrm6i7nmsjhq4-fmd-server-0.14.1
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260401.1e6f1bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2a8kg67dvsr672sra15jyy7nyf107mwd-source`


### Notify maintainers

@jthulhu 
@j0hax 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505992
