From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tabnine.src
Date: Fri, 02 Oct 2026 22:10:56 +0000
Message-ID: <569600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569600
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A tabnine.src

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix-build -A tabnine.src
this derivation will be built:
  /nix/store/1iinxiq4kmv44yrj041b910hycg0fkv6-TabNine.zip.drv
building '/nix/store/1iinxiq4kmv44yrj041b910hycg0fkv6-TabNine.zip.drv'...
structuredAttrs is enabled

trying https://update.tabnine.com/bundles/4.154.0/x86_64-unknown-linux-musl/TabNine.zip
curl: (6) Could not resolve host: update.tabnine.com
Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
curl: (6) Could not resolve host: update.tabnine.com
Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
curl: (6) Could not resolve host: update.tabnine.com
Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
curl: (6) Could not resolve host: update.tabnine.com
error: cannot download TabNine.zip from any mirror
```

### Additional context

DNS record for `update.tabnine.com` disappeared, so the package should switch to another mirror

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7-zen1, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

@lovesegfault 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569600
