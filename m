From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] turbo-unwrapped: 2.9.18 -> 2.11.7
Date: Sun, 05 Jul 2026 12:01:50 +0000
Message-ID: <538655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538655
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://turborepo.dev/blog/2-10
changelog: https://github.com/vercel/turborepo/releases/tag/v2.11.7
diff: https://github.com/vercel/turborepo/compare/v2.9.18...v2.11.7

changelogs
https://github.com/vercel/turborepo/releases/tag/v2.10.0
https://github.com/vercel/turborepo/releases/tag/v2.10.1
https://github.com/vercel/turborepo/releases/tag/v2.10.2
https://github.com/vercel/turborepo/releases/tag/v2.10.3
https://github.com/vercel/turborepo/releases/tag/v2.10.4
https://github.com/vercel/turborepo/releases/tag/v2.10.5
https://github.com/vercel/turborepo/releases/tag/v2.10.6
https://github.com/vercel/turborepo/releases/tag/v2.10.7
https://github.com/vercel/turborepo/releases/tag/v2.10.8
https://github.com/vercel/turborepo/releases/tag/v2.10.9
https://github.com/vercel/turborepo/releases/tag/v2.10.10
https://github.com/vercel/turborepo/releases/tag/v2.10.11
https://github.com/vercel/turborepo/releases/tag/v2.10.12
https://github.com/vercel/turborepo/releases/tag/v2.10.13
https://github.com/vercel/turborepo/releases/tag/v2.11.0
https://github.com/vercel/turborepo/releases/tag/v2.11.1
https://github.com/vercel/turborepo/releases/tag/v2.11.2
https://github.com/vercel/turborepo/releases/tag/v2.11.3
https://github.com/vercel/turborepo/releases/tag/v2.11.4
https://github.com/vercel/turborepo/releases/tag/v2.11.5
https://github.com/vercel/turborepo/releases/tag/v2.11.6
https://github.com/vercel/turborepo/releases/tag/v2.11.7

Turbo now has ghostty as a dependency so it requires a bit of Zig hackery to build properly. Also updated the updateScript so future updates can be handled by `r-ryantm` again. All of the old `buildInputs` don't seem necessary anymore, so I removed them.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538655
base-commit: 239964881c66cc0b8d419e2af7e223111079162b
