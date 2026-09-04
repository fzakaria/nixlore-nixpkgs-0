From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Fri, 04 Sep 2026 15:40:19 +0000
Message-ID: <559941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Dora SSR game engine package.

Dora SSR is a cross-platform 2D/3D game engine with Lua scripting support. This package builds its bundled/forked engine components from source, including SDL2, bgfx, the Love2D subset, the Wa runtime, and the Rust runtime. These bundled components are statically linked into the Dora SSR executable, which remains dynamically linked to system libraries such as glibc, OpenGL, X11, and D-Bus.

Homepage: https://dora-ssr.net/

- License: MIT + Spine Runtimes License (`unfreeRedistributable`)
- Platforms: x86_64-linux, aarch64-linux
- Build time: ~20 minutes

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI assistance disclosure: This contribution was prepared with non-trivial assistance from OpenAI Codex. I reviewed the changes and take responsibility for them.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559941
base-commit: 46e6a5910b200ecd1672ce10e2dc0ee7d0518dda
