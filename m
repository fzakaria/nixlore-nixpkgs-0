From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fira-go
Date: Wed, 24 Dec 2025 17:34:24 +0000
Message-ID: <473894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473894
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Fira-go as of this commit https://github.com/NixOS/nixpkgs/commit/cccc04f4903c3e36d47b8a5e16c0641d950ef884 last week changes the source from github to https://carrois.com/fira/ - in the process breaking the build due to a zip contents issue. 






### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/2vmp2ix1b5vqisz8wv65lmhj4010zfrz-source.drv' failed with exit code 1;
┃        last 8 log lines:
┃        >
┃        > trying https://carrois.com/downloads/FiraGO/Download_Folder_FiraGO_1001.zip
┃        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
┃        >                                  Dload  Upload   Total   Spent    Left  Speed
┃        > 100 52116k 100 52116k   0     0  6011k     0   0:00:08  0:00:08 --:--:--  6418k
┃        > unpacking source archive /build/Download_Folder_FiraGO_1001.zip
┃        > error: zip file must contain a single file or directory.
┃        > hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`


### Notify maintainers

@mdaniels5757
@loicreynier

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473894
