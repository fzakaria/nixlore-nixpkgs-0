From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] docs: add header feature to nrd to inject a custom headers
Date: Fri, 26 Jun 2026 13:26:10 +0000
Message-ID: <535662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535662
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `header` feature to nixos-render-docs and untilize it in the following two commits.

The header may contain arbitrary content.
In case of nixpkgs / nixos we use it to display am improved nav bar to jump between manuals.

The nix-manual may still be added as another tab later, we excluded that for now, because there is no way back from the nix manual

Screenshots of different resolutions blow.

## Nixpkgs manual

### Desktop

https://github.com/user-attachments/assets/74f41478-f094-49d7-b6a3-cdf22a76f522

### Mobile

https://github.com/user-attachments/assets/a1536933-0c0e-479c-9e6c-8f3452e3e1f8

## Nixos manual

### Desktop

https://github.com/user-attachments/assets/84fa1d96-7b91-4c15-b72d-0af653917950

### Mobile

https://github.com/user-attachments/assets/8824283b-52c1-4b97-bb48-cc2d3517fc7d

## Appendixes

Look also fine to me.

## Concerns

- switching tabs is a very heavy job for the browser (exhaustive manual lenght)
  - this will improve once we can split the pages

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535662
base-commit: 89cf7a0e65f54c6990c3fab27e2148b2b5812295
