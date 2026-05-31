From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] losange: init at 0.10.1
Date: Sun, 31 May 2026 01:42:37 +0000
Message-ID: <526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds [Losange](https://github.com/tymmesyde/Losange), a simple [Stremio](https://stremio.com/) client for GNOME made with [Relm4](https://github.com/Relm4/Relm4).

[stremio-linux-shell](https://github.com/Stremio/stremio-linux-shell) already exists in nixpkgs but that client uses CEF (upstream switched from CEF to webkit but new version not released yet).

Losange doesn't use CEF or webkit it is built using Relm4 and uses [stremio-core](https://github.com/Stremio/stremio-core) + libmpv under the hood.

I based this derivation on [@fxzzi's derivation](https://gitlab.com/fazzi/azzipkgs/-/blob/d915e25e038e34cf60614e1110aafd179b1c8b3a/pkgs/losange/package.nix).

@fxzzi @thunze let me know if you want to be added to maintainers list.

P.S. could the PR reviewer/merger kindly also add the relevant backport label to this PR? `26.05` just got released and it would be nice to also have this packge in the stable `26.05` channel.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/526191
base-commit: 782ea0b931e5f6e74a92bd1ece9ab60e1d6c2693
