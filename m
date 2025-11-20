From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grafana: phones home
Date: Thu, 20 Nov 2025 16:12:54 +0000
Message-ID: <463514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463514
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have a machine set up with some basic monitoring (https://codeberg.org/eicas/bastion), and while looking at its network traffic I happened to notice it seems to be performing https requests to 34.120.177.193

While we generally follow upstream, I think this kind of 'phone home' functionality makes sense to disable at the distro level.

### Steps to reproduce

install grafana, observe network traffic

### Expected behaviour

no phoning home

### Screenshots

_No response_

### Relevant log output

```console
17:06:01.055475 IP 193.177.120.34.bc.googleusercontent.com.https > bastion.44754: Flags [.], ack 1838, win 1044, options [nop,nop,TS val 681031244 ecr 3979079239], length 0
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251118.1c0c31d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11pre891611.b6a8526db03f"`
 - nixpkgs: `not found`

### Notify maintainers

@offlinehacker @fpletz @globin @Ma27 @Frostman @ryan4yin 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463514
