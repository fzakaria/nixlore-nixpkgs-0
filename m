From: "drnfc" <drnfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ceph: Module 'cephadm' has failed dependency: loading asyncssh library:No module named 'asyncssh'
Date: Fri, 28 Aug 2026 10:10:51 +0000
Message-ID: <557347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557347
X-GitHub-Login: drnfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Cephadm can't run becasue asyncssh isn't available

### Steps to reproduce

1. setup a ceph cluster
2. attempt to use cephadm

### Expected behaviour

ceph adm works without error

### Screenshots

_No response_

### Relevant log output

```console
From my ceph -s
the other errors are purely on me:

  cluster:
    id:     8372f430-3d02-49bb-aade-68db366d07bc
    health: HEALTH_WARN
            mon is allowing insecure global_id reclaim
            1 MDSs report slow metadata IOs
            Module 'cephadm' has failed dependency: loading asyncssh library:No module named 'asyncssh'
            1 monitors have not enabled msgr2
            Reduced data availability: 2 pgs inactive

  services:
```

### Additional context

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`



### System metadata

@adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557347
