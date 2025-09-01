From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: privacylevel - typo in pihole.toml
Date: Mon, 01 Sep 2025 12:47:57 +0000
Message-ID: <439173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439173
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I set the privacy level via `services.pihole-ftl.privacyLevel = 3;`, I got 0 (the default) It can be also seen in the pihole.toml.

I don't understand why, the module.nix file seems ok. But when I add this one, I got the desired output (level 3): `services.pihole-ftl.settings = { misc.privacylevel = 3; }`

And the ducomentation of the option `services.pihole-ftl.privacyLevel` is wrong. The mentioned example value is a string, that doesn't work.

### Steps to reproduce

Create a conf with `services.pihole-ftl.privacyLevel = 3;`.

### Expected behaviour

services.pihole-ftl.privacyLevel = 3; should be equal to services.pihole-ftl.settings = { misc.privacylevel = 3; }

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/i2ph69njb7121m5z49mjmiy4bqjd6vrl-stdenv-linux
copying path '/nix/store/i2ph69njb7121m5z49mjmiy4bqjd6vrl-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-2-pve, NixOS, 25.11 (Xantusia), 25.11pre854036.d7600c775f87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/07hkvdl87d0ya7p6ssilpiiv0lns1df8-nixos/nixos`

### Notify maintainers

@averyvigolo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439173
