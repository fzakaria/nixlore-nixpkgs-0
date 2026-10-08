From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: fails to launch on x86_64 linux after recent update error: fatal allocator error: invalid uninitialized allocator usage
Date: Thu, 08 Oct 2026 10:34:16 +0000
Message-ID: <571679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Full error
```bash
fatal allocator error: invalid uninitialized allocator usage
/nix/store/890lh0vra5ivz0lwjwswc68728nj4mcq-brave-1.96.61/bin/.brave-wrapped: line 30: 71545 Aborted                    "$HERE/brave" "$@"
```

- I tried all generic troubleshooting steps that I got while looking online.
- It works on `26.11.20260926.e158d9e` (brave version: 1.95.104)
- Weirdly If i keep brave at 1.95.104 (via overrideAttrs) and update rest then same err with 1.95.104

### Steps to reproduce

- Launch latest version of brave

### Expected behaviour

It should launch.

### Screenshots

_No response_

### Relevant log output

```console
fatal allocator error: invalid uninitialized allocator usage
/nix/store/890lh0vra5ivz0lwjwswc68728nj4mcq-brave-1.96.61/bin/.brave-wrapped: line 30: 71545 Aborted                    "$HERE/brave" "$@"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20260926.e158d9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0sz56kl87sha5q7lc4fb4vxjlwj45awf-source`

### Notify maintainers

@uskudnik, @rht @jefflabonte
      @nasirhm
      @buckley310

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
GitHub: https://github.com/NixOS/nixpkgs/issues/571679
