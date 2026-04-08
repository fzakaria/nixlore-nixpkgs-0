From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: defaultGateway as string no longer works
Date: Wed, 08 Apr 2026 09:39:04 +0000
Message-ID: <507838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507838
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I recently switched a server to a version in `master` and noticed that my `networking.defaultGateway`, which was set to a static string IP no longer applied. I had to set the value as an attrset instead, specifying the `interface` before it would take effect.

### Steps to reproduce

Disable DHCP and set a defaultGateway as a string. Recent versions of nixpkgs don't seem to apply this to the first interface.

I believe the released 25.11 does apply this.

### Expected behaviour

Applies the default gateway to e.g. eth0.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I'm using a flake for this system. 
 
- system: `"aarch64-linux"`
 - host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260405.47f052e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/qm6ny2kyaz47a4avwizvpfrhr83jams1-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507838
