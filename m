From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: readest: edge tts not working
Date: Sun, 09 Nov 2025 17:12:29 +0000
Message-ID: <460101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Selecting a edge tts model is not working, playback isn't working either

### Steps to reproduce

- `nix shell github:NixOS/nixpkgs/nixos-unstable#readest`
- enable playback mode
- try to select an edge model (not working)
- try to start playback (not working)

### Expected behaviour

I would expect the playback to work via the edge tts model (similar to the mobile version).

### Screenshots

_No response_

### Relevant log output

The entire output when running via cli and trying to start playbck:

```console
Allowed directory in fs_scope: "/nix/store/2naclb9x3whmh088s8flf29h34ifjbmb-readest-0.9.91/bin"
Allowed directory in asset_protocol_scope: "/nix/store/2naclb9x3whmh088s8flf29h34ifjbmb-readest-0.9.91/bin"
```

### Additional context

This problem was also present on mobile (a few versions back), but has been fixed in the newest (0.9.91) version, which I tried on PC as well.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-sourc

### Notify maintainers

@eljamm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460101
