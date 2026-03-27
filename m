From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plymouth: add support for building without systemd
Date: Fri, 27 Mar 2026 23:16:53 +0000
Message-ID: <504245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504245
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

modify the `plymouth` package to allow building without `systemd` (and `udev`) - very useful in scenarios where you want to run `plymouth` from `nixpkgs` but aren't running `nixos`

marking as draft because there was a small compilation bug upstream ... ~~we can merge this PR after the next `plymouth` version bump and the included `fetchpatch` will be dropped~~ i didn't realize how long upstream goes between releases... :sweat_smile: the patch is tiny, accepted upstream, and has been [tested](https://private-user-images.githubusercontent.com/7755101/565174816-06fa2081-9854-4907-914f-7aa35507df0c.mp4?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzUwOTA0NzEsIm5iZiI6MTc3NTA5MDE3MSwicGF0aCI6Ii83NzU1MTAxLzU2NTE3NDgxNi0wNmZhMjA4MS05ODU0LTQ5MDctOTE0Zi03YWEzNTUwN2RmMGMubXA0P1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI2MDQwMiUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNjA0MDJUMDAzNjExWiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9MDI1MmRlNDFlODE2NTJlM2JjZTVlNzQ2YWYwZjEyMmI1NzVlNzQwN2Q2Y2NhZWEwNmM2NzdkMGIwYmJmNzdmYiZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.D9y56nQbC0x6dRbsyceREHkmBXi4mKkm8gWjlWZJVis)... so let's merge this now :+1:

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504245
base-commit: c111fb7e5e3470ebff931cb2fb412ee79d8a4afb
