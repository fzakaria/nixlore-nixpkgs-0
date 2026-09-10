From: "kkanden" <kkanden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/memos: missing `port` option
Date: Thu, 10 Sep 2026 18:35:05 +0000
Message-ID: <561969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561969
X-GitHub-Login: kkanden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The modules exposes an `openFirewall` option which references `cfg.port` which is a nonexistent option. This results in an error.

### Steps to reproduce

 set `openFirewall` to true.

### Expected behaviour

the `port` option is either predefined with a default or `openFirewall` should be removed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11.20260907.dc5d91f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/oliwia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/oliwia/.nix-profile/etc/xdg/nix/nix.conf:/home/oliwia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/oliwia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/oliwia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8sg28drxkav5yl3na1w98xz4g238vysa-lix-2.95.2/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/byjzdjpvrh042l85fmnvrd3c9hlqaygf-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561969
