From: "D7TUN6" <D7TUN6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reaper: fails to launch on x86_64-linux
Date: Fri, 10 Oct 2025 17:05:13 +0000
Message-ID: <450738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450738
X-GitHub-Login: D7TUN6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When i try to launch reaper after last channel update it fails with error:

`Error loading '/nix/store/0nk9kf7hbqprnk7d7gncr5cy3q3ajb54-reaper-7.47/opt/REAPER/libSwell.so': /nix/store/0nk9kf7hbqprnk7d7gncr5cy3q3ajb54-reaper-7.47/opt/REAPER/libSwell.so: undefined symbol: g_unichar_get_script`

### Steps to reproduce

1) Use nixos-unstable with 2dad7af78a18 commit
2) Install reaper via environment.systemPackages
3) Run it

### Expected behaviour

Reaper opens normally and i can start working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/npsan903n6s1f30nrip3fvqkmx8fxwgg-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@atinba @ilian @orivej @uniquepointer @viraptor

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450738
