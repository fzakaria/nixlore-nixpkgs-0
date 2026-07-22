From: "connerohnesorge" <connerohnesorge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] khronoscope: init at 0-unstable-2025-02-25
Date: Wed, 22 Jul 2026 00:37:05 +0000
Message-ID: <544391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544391
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds [khronoscope](https://github.com/hoyle1974/khronoscope), a Kubernetes cluster inspector inspired by k9s that records resource changes as your cluster runs and lets you rewind through its history with VCR-style controls.

The upstream project has no semver release, so this packages the tip of the `main` branch using the `0-unstable-<date>` convention. The `updateScript` tracks `main` for future bumps.

Built and run locally on `aarch64-darwin`.

###### Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Formatted with `nixfmt-rfc-style`.
- [x] `meta.description`, `meta.homepage`, `meta.license`, `meta.mainProgram`, and `meta.maintainers` set.

###### Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544391
base-commit: c95677212e3c0ff8371dc175bd45aabb7cf49da2
