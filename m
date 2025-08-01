From: "xyzst" <xyzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flyctl: build information in `flyctl version` is missing
Date: Fri, 01 Aug 2025 02:56:25 +0000
Message-ID: <430015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430015
X-GitHub-Login: xyzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi - I notice when I run `flyctl version` some of the build information properties are missing/incomplete.
```shell
# flyctl version
flyctl v0.3.161 darwin/arm64 Commit: <none> BuildDate: 1970-01-01T00:00:00Z
```
I downloaded latest release for my platform from https://github.com/superfly/flyctl/releases and re-ran same command:
```shell
# ./flyctl version
flyctl v0.3.164 darwin/arm64 Commit: f767253a8e91ffc2706346c8366b597dfc455a98 BuildDate: 2025-07-30T12:20:14Z
```
It would be nice if this information can be populated as part of building `pkgs.flyctl`.

### Steps to reproduce

* `nix shell nixpkgs#flyctl --command flyctl version`

### Expected behaviour

Instead of `... Commit: <none> BuildDate: 1970-01-01T00:00:00Z`, should output the actual values for the release version

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/agbbjxvdcp9dydmrn2hf3s652k547rbc-source`

### Notify maintainers

@adyta
@jsierles
@techknowlogick
@RaghavSood

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430015
