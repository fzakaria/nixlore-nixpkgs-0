From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: radicle-node
Date: Sun, 21 Dec 2025 07:35:16 +0000
Message-ID: <472901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472901
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- build *radicle-node*

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316406935

### Relevant log output

```console
1765946808 test: rad clone: Fetching rad:z2RoAUUaPoFM3CaqHp5BaEYEXFM3C from the network, found 1 potential seed(s).
1765946808 test: rad clone: ✓ Target met: 1 seed(s)
1765946808 test: rad clone: ✓ Creating checkout in ./heartwood..
1765946808 test: rad clone: ✓ Remote alice@z6MknSLrJoTcukLrE435hVNQT4JUhbvWLX4kUzqkEStBU8Vi added
1765946808 test: rad clone: ✓ Remote-tracking branch alice@z6MknSLrJoTcukLrE435hVNQT4JUhbvWLX4kUzqkEStBU8Vi/master created for z6MknSLrJoTcukLrE435hVNQT4JUhbvWLX4kUzqkEStBU8Vi
1765946808 test: rad clone: ✓ Repository successfully cloned under /build/.tmpDlyVSf/heartwood/
1765946808 test: rad clone: ╭──────────────────────╮
1765946808 test: rad clone: │ heartwood            │
1765946808 test: rad clone: │                      │
1765946808 test: rad clone: │ 0 issues · 0 patches │
1765946808 test: rad clone: ╰──────────────────────╯
1765946808 test: rad clone: Run `cd ./heartwood` to go to the repository directory.
1765946808 test: Ran command `rad clone` (status=0)
1765946809 test_cob_deletion       cob: Loading object of type xyz.radicle.issue at 468b80d926cc0648d769002104d095bd64bde7ec

thread 'test_cob_deletion' (24127) panicked at crates/radicle-cli/tests/commands.rs:1735:5:
assertion failed: bob_issues.get(issue_id).unwrap().is_some()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
1765946809 test: Node z6Mkt67GdsW7715MEfRuP4pSZxJRJh6kj6Y48WRqVv4N1tRk shutting down..
```

### Additional context

seems like a flaky test

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251218.def3da6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/misile/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/misile/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/misile/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/misile/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/f3phg71mppsdj69cb63xllf1nnigzr2s-source`

### Notify maintainers

@amesgen @lorenzleutgeb @Defelo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472901
