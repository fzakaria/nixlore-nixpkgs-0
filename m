From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] jitsi-meet: 1.0.8792 -> 1.0.9365
Date: Fri, 28 Aug 2026 21:18:04 +0000
Message-ID: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jitsi hasn't been updated for a very long time... i wanted to set it up for grenoble nix user group meetup streaming

i have tried this in my deployment at https://meet.ysun.co/ with https://github.com/stepbrobd/inc/commit/058eb9dedd2e2a9869101e60f2519c1812d562a2 and this is a PR upstreaming my local changes

superseds:
- https://github.com/NixOS/nixpkgs/pull/449276
- https://github.com/NixOS/nixpkgs/pull/548655
- https://github.com/NixOS/nixpkgs/pull/548654
- https://github.com/NixOS/nixpkgs/pull/448775
- https://github.com/NixOS/nixpkgs/pull/548651
- https://github.com/NixOS/nixpkgs/pull/447966
- https://github.com/NixOS/nixpkgs/pull/448130
- https://github.com/NixOS/nixpkgs/pull/548649
- https://github.com/NixOS/nixpkgs/pull/548652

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/557515
base-commit: 525742ace88e6cf2e3452dc4cda7ab05514701ba
