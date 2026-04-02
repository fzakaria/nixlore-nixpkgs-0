From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openapi-generator-cli
Date: Thu, 02 Apr 2026 12:03:58 +0000
Message-ID: <505996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505996
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build nixpkgs#openapi-generator-cli` (will then build from source), then fail with hash mismatch.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

[324863125](https://hydra.nixos.org/build/324863125) [324268530](https://hydra.nixos.org/build/324268530)

### Relevant log output

```console
maven-deps-openapi-generator-cli> [INFO] Total time:  23:43 min
maven-deps-openapi-generator-cli> [INFO] Finished at: 2026-04-02T11:52:46Z
maven-deps-openapi-generator-cli> [INFO] ------------------------------------------------------------------------
maven-deps-openapi-generator-cli> [INFO] 67 goals, 67 executed
maven-deps-openapi-generator-cli> buildPhase completed in 23 minutes 49 seconds
maven-deps-openapi-generator-cli> Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/f2xw20ci0mviki33zk7c5np65d973bhp-maven-deps-openapi-generator-cli-7.18.0.drv':
         specified: sha256-17siKb+TIYAuY1p7+1mcc3QY+Rfnsoy+CJiWT5LFM0w=
            got:    sha256-TYFgaLHKbwwOyXxsT9In4iKLFF7P+yKfj7BC+rPUXiE=
error: Cannot build '/nix/store/88x536n1dxl2qz1i4ck7ynqhfvgc0arx-openapi-generator-cli-7.18.0.drv'.
       Reason: 1 dependency failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.7-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.17.0) 2.33.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`



### Notify maintainers

@booxter @Shou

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505996
