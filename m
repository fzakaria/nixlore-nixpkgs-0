From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dependency-track.frontend
Date: Mon, 21 Sep 2026 10:46:12 +0000
Message-ID: <565495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565495
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Using NixOS Unstable: `nix build nixpkgs#dependency-track.frontend`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/d337rad1n3bry5mgmkc226p1kaq36k5r-1575.patch?full_index=1.drv':
           likely URL: (unknown)
            specified: sha256-Wo+6yXa/8jB/pph0DTNsFz6lK3sedvro+7yvLSKes9c=
                  got: sha256-MPwcjoAr45TxKXDB8g43xv6sMf1IHwCgU3tdHGJvnCY=
        expected path: /nix/store/s8j1md6vygsdfvmg6129ndpig43w2mk9-1575.patch?full_index=1
             got path: /nix/store/lg99m94vlc8p4d9zma5a3ry919d5lnmi-1575.patch?full_index=1
error: 1 dependencies of derivation '/nix/store/1gkihfyr6ny9nlgynmi3xx49a2b2bk2h-dependency-track-frontend-4.14.2-npm-deps.drv' failed to build
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: Failed to open archive (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error: 1 dependencies of derivation '/nix/store/lyzh7k2v8cnr8vdkrg3mj5d3q1y6l7q5-dependency-track-frontend-4.14.2.drv' failed to build
```

### Additional context

It seems like the contents of the patch have changed, leading to a hash mismatch when trying to build the frontend.

The frontend isn't built by Hydra, so the build doesn't fail there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.43, NixOS, 26.05 (Yarara), 26.05.20260809.fcb8fcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/netali/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/netali/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/netali/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/netali/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3rdl26142n3nrfark6z8zrih0aqlmggh-lix-2.94.2/share`
 - nixpkgs: `/nix/store/3q3nxq654mkwc8gdis90hm8y3ns17rdh-source`

### Notify maintainers

@e1mo @xanderio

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565495
