From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop urandom
Date: Wed, 14 Jan 2026 16:42:32 +0000
Message-ID: <480085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480085
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No [pull requests](https://github.com/NixOS/nixpkgs/pulls?q=author%3Aurandom2) since 2024, no [comments](https://github.com/NixOS/nixpkgs/pulls?q=commenter%3Aurandom2) since 2024. Looking at his GitHub activity, he seems to be gone AWOL. Thus dropping per [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)

@urandom2 if you object to being dropped please respond saying so within a week. Even if you don't make it, you are of course welcome back whenever you would like!

@NixOS/nixpkgs-core With removing him, there will be a lot of small packages without a maintainer. I guess, as long as they are not broken, they can be kept around. But for the following, I'd like your input:

For the following packages, I will file a removal PR:

- [x] olaris-server: marked broken; #480308
- [x] coreth: Darwin build broken since 2024; upstream has superceded this package by avalanchego, which is also part of nixpkgs #480207
- [ ] gotrue, gotrue-supabase: deprecated upstream (see https://github.com/NixOS/nixpkgs/pull/434687#issuecomment-3205551027); has a dependent library that needs bumping prior (#480059)

The following packages are marked as unmaintained upstream, so probably also fit for removal when there is no maintainer here:
- [ ] ~~jobber~~
- [ ] ~~aaxtomp3~~
- [x] popura #480330

For the following, I'm not sure:
- [ ] ~~dockstarter: Not updated in nixpkgs in years. As this deals with "easy setup with Docker", it is probably not used and can be removed~~
- [ ] ~~linx-server: unmaintained webserver software. Upstream mentions more active forks, but this needs more digging. Removal?~~

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480085
base-commit: 1186befff80022d4a89a0b831ed4f9bfd7d5a31b
