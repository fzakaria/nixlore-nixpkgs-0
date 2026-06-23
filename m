From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lixPackageSets.latest.lix
Date: Tue, 23 Jun 2026 19:31:14 +0000
Message-ID: <534713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534713
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

- `nix build nixpkgs/nixos-26.05#lixPackageSets.latest.lix`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/332131086

### Relevant log output

```console
Summary of Failures:

6/6 check - lix:libstore-unit-tests [1;31mFAIL          [0m 1319.27s   killed by signal 4 SIGILL
```

### Additional context

The build for nixos-unstable is fine, so somewhere the derivations have diverged

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.05 (Yarara), 26.05.20260618.e8210c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiskae/.config/nix/nix.conf:/nix/store/j2rc2z2nfv6rfncvnfa9b8wxvjyvyjjv-plasma-workspace-6.6.5/etc/xdg/nix/nix.conf:/nix/store/qiq8caxqaq7l861ra0rzm9xhgxwmnc0m-kglobalacceld-6.6.5/etc/xdg/nix/nix.conf:/nix/store/1qdbg1pm35jg71vcn81pm4dfckrsfllr-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiskae/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiskae/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiskae/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p2hwi96xf5iwc719jspcn1c0dh3sn7rp-lix-2.95.2/share`
 - nixpkgs: `/nix/store/zny1nwmq6v9bkmjgpqrgngy7n7653mfh-source`

### Notify maintainers

@NixOS/lix-maintainers @lf- @Qyriad @RaitoBezarius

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534713
