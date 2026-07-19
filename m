From: "MATE-linux" <MATE-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Sun, 19 Jul 2026 16:15:04 +0000
Message-ID: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Assisted-by: AI translation (DeepSeek)`

#### Description of changes
Added Extera Next application version unstable-2026-07-17 as package `extera-next`.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

#### Compliance with standards
- [x] My commits follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] I have read the [review and merge conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#review-and-merge-conventions)
- [x] I understand that my contribution will be licensed under the terms of [COPYING](https://github.com/NixOS/nixpkgs/blob/master/COPYING)

#### Additional information:
- This is a Matrix client, a fork of Fluffychat. Tested on `x86_64-linux`: logged in successfully, messages decrypt correctly. Package placed in `pkgs/by-name/ex/extera-next/`.
- Source code: https://github.com/ExteraApp/Extera, unstable version built from a tested and known working commit tagged as `bump version`.
- Official project website: https://extera.xyz/
- The application uses OpenGL 3.0. If the application crashes with error:
```
No provider of glBlitFramebuffer found.  Requires one of:
   Desktop OpenGL 3.0
   GL_ARB_framebuffer_object
   OpenGL ES 3.0
   GL_EXT_framebuffer_blit
   GL_NV_framebuffer_blit
```
it is recommended to use software rendering:
```bash
LIBGL_ALWAYS_SOFTWARE=1 extera-next
```
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543540
base-commit: d3c727a4352b239081d97f55882d534e3c390ef8
