From: "kevinholtkamp" <kevinholtkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: Steam updates at startup, "Could not start dynamically linked executable" when starting game
Date: Sat, 13 Sep 2025 08:52:01 +0000
Message-ID: <442573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442573
X-GitHub-Login: kevinholtkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When launching steam, I get the steam update window, which I have never seen before.

When launching a game through steam, it just does not start.

When launching it directly from Terminal, I get the following error:
```
Could not start dynamically linked executable: ./TerraTechLinux64.x86_64
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Steps to reproduce

Run `sudo nixos-rebuild switch` with steam being in your packages.

Install a game with made for Linux.

Run it.

### Expected behaviour

Game should start

### Screenshots

_No response_

### Relevant log output

```console
Could not start dynamically linked executable: ./TerraTechLinux64.x86_64
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Additional context

Games ran perfectly fine a few days ago and steam did not update at startup

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.05 (Warbler), 25.05.20250715.32a4e87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixpkgs"`
 - nixpkgs: `/nix/store/jl26axy7sw11p9xmlf5lky49ww02q1w9-nixpkgs/nixpkgs`


### Notify maintainers

@jagajaga @Atemu @K900 @mkg20001 @Atemu @K900 @mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442573
