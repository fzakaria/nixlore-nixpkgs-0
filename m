From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: Screen Capture (PipeWire) does not capture game
Date: Mon, 22 Dec 2025 03:17:02 +0000
Message-ID: <473155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473155
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Old Stable (25.05)

### Describe the bug

When i try to record Borderlands 4 this way, i only have a black screen in the recording. When i'm not in the game, i do see the desktop.

### Steps to reproduce

0. Open OBS
1. Create Scene with Screen Capture (PipeWire)
2. Select main screen
3. Start Recording
4. Start game
5. Play a bit
6. Stop game
7. Stop Recording
8. Check Recording

### Expected behaviour

Screen Capture (PipeWire) does capture what i see on the screen.

### Screenshots

https://github.com/user-attachments/assets/41c90a4a-e53b-492a-9872-ef2346a65dda

### Relevant log output
```console

```
### Additional context

Hardware:
- Intel [i9-9900K](https://ark.intel.com/content/www/us/en/ark/products/186605/intel-core-i9-9900k-processor-16m-cache-up-to-5-00-ghz.html) Processor
- NVIDIA GeForce RTX 4070 GPU
- 64 GB DDR4 RAM (3200 MHz)
- Samsung 970 EVO Plus 1TB NVMe M.2 SSD

Desktop:
- Pantheon

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.05 (Warbler), 25.05.811621.c8aa8cc00a5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/9iswvhwdhwri7ng3qrqjy5ppw710gpd4-nixos-25.05/nixos`

### Notify maintainers

@jb55 @materusPL @fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473155
