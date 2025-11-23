From: "pastadudes" <pastadudes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: SIGABRT, could not find qtwebengine resources
Date: Sun, 23 Nov 2025 11:02:54 +0000
Message-ID: <464226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464226
X-GitHub-Login: pastadudes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

qutebrowser uses the wrong path for qtwebengine resources (checked with ls and that does not exist)

### Steps to reproduce

1. install from nixpkgs-unstable
2. launch it through the command line
3. can't find resources

### Expected behaviour

qutebrowser finds qtwebengine resources and launches

### Screenshots

https://github.com/user-attachments/assets/c2416665-2581-4441-b950-6cf30994484f

### Relevant log output
```console
~> qutebrowser
09:43:18 INFO: Run :adblock-update to get adblock lists.
09:43:18 CRITICAL: The following paths were searched for Qt WebEngine resources:
  /nix/store/iz5wcqaw3kpwm7vk0xi97m7zq7wi3m2r-qtwebengine-6.9.0/resources
but could not find any.

Error: nu::shell::terminated_by_signal

  × External command was terminated by a signal
   ╭─[entry #15:1:1]
 1 │ qutebrowser
   · ─────┬─────
   ·      ╰── terminated by SIGABRT (6)
   ╰────
```
### Additional context

_No response_

### System metadata

~> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@jagajaga
@rnhmjoj
@ebzzry
@dotlambda
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464226
