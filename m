From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ida-free: Unfortunately, we cannot download file ida-free-pc_92_x64linux.run automatically.
Date: Wed, 11 Mar 2026 23:01:12 +0000
Message-ID: <499068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499068
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
nix run nixpkgs#ida-free --impure
error: builder for '/nix/store/iwxbvq9s3mj5gmaygq0m9lcdrx6dvymq-ida-free-pc_92_x64linux.run.drv' failed with exit code 1;
       last 11 log lines:
       >
       > ***
       > Unfortunately, we cannot download file ida-free-pc_92_x64linux.run automatically.
       > Please go to https://my.hex-rays.com/dashboard/download-center/installers/release/9.2/ida-free to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 ida-free-pc_92_x64linux.run
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/ida-free-pc_92_x64linux.run
       >
       > ***
       >
       For full logs, run:
        nix log /nix/store/iwxbvq9s3mj5gmaygq0m9lcdrx6dvymq-ida-free-pc_92_x64linux.run.drv
error: 1 dependencies of derivation '/nix/store/3nwndf2zg2bimn9may9zdi4s9wb5d2a8-ida-free-9.2.drv' failed to build
```

### Steps to reproduce

```
nix run nixpkgs#ida-free
```

### Expected behaviour

Just run ida-pro

### Screenshots

_No response_

### Relevant log output

```console
***
Unfortunately, we cannot download file ida-free-pc_92_x64linux.run automatically.
Please go to https://my.hex-rays.com/dashboard/download-center/installers/release/9.2/ida-free to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 ida-free-pc_92_x64linux.run
or
  nix-prefetch-url --type sha256 file:///path/to/ida-free-pc_92_x64linux.run

***
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05.20260306.aca4d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/restranger/.config/nix/nix.conf:/nix/store/fv8g661xjff7swvpx5dzhg01rd76rp5v-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/restranger/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/restranger/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/restranger/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/499068
