From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dump1090-fa: network not working
Date: Tue, 27 Oct 2026 20:15:29 +0000
Message-ID: <579775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579775
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It's impossible to connect to dump1090-fa, as it runs with `PrivateNetwork=true`.

### Steps to reproduce

Enable dump1090-fa.

### Expected behaviour

It should be possible to connect to dump1090-fa on port 30002/etc.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`systemd.services.dump1090-fa.serviceConfig.PrivateNetwork = lib.mkForce false;` is a functioning workaround.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.160, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: x86_64-linux
Additional system types: armv7l-linux, i686-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leo60228/.config/nix/nix.conf:/nix/store/hrqhxi7nck3jd4mbwvcfm1nqh7cq4jbk-plasma-workspace-6.8.1/etc/xdg/nix/nix.conf:/nix/store/yzc9xi3ck1zzns19sryw0857a36pqk5c-kwin-6.8.1/etc/xdg/nix/nix.conf:/nix/store/1xm2g4kfz3sgqaw99lb37ji9h8114p6h-baloo-6.31.0/etc/xdg/nix/nix.conf:/home/leo60228/.config/kdedefaults/nix/nix.conf:/home/leo60228/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leo60228/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leo60228/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leo60228/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leo60228/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/45fw4c66armysykrwib88ky9cp33nrzi-lix-2.96.0/share`
 - channels(root): `""`
 - channels(leo60228): `""`
 - nixpkgs: `/nix/store/zqznszbq59yjk0cm3ray4pfyglaps6qb-source`

### Notify maintainers

@aciceri 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/579775
