From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wootility: desktop entry icon not found
Date: Fri, 06 Mar 2026 23:41:43 +0000
Message-ID: <497398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497398
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After https://github.com/NixOS/nixpkgs/pull/491277, its icon is no longer detected for desktop entries (at least for quickshell) , using directory names like 64x64, 512x512, and pixmaps works fine, but not names like 600x600 or 1024x1024

### Steps to reproduce

1. Open something that displays desktop entry icons (For me it was quickshell - caelestia)
2. Note that Wootility's icon is not found
3. Override installation to change `install -Dm444 ${contents}/Wootility.png -t $out/share/icons/hicolor/1024x1024/apps` into `install -Dm444 ${contents}/Wootility.png -t $out/share/icons/hicolor/512x512/apps`
4. Reinstall & restart
5. Note that Wootility's icon is shown

### Expected behaviour

Wootility icon shows up in launchers

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260306.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/m5a8xsff7bqf4q1hvcxfa2bmpqckzl8i-source`

### Notify maintainers

@pancaek 
@sodiboo
@returntoreality

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497398
