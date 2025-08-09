From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asahi-plymouth-theme: init at 0.2
Date: Sat, 09 Aug 2025 20:22:20 +0000
Message-ID: <432344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hompage: https://github.com/AsahiLinux/asahi-plymouth

Fun little plymouth boot splash meant to mimic Apple's bootsplash but for Asahi machines.

Module configuration for testing:
``` nix
{
   boot.plymouth.enable = true;
   boot.plymouth.theme = "asahi";
   boot.plymouth.themePackages = [ pkgs.asahi-plymouth-theme ];
}
```
Known limitation of not being present during the LUKS password prompt screen. Also, the bar doesn't fill up all the way possibly due to how fast NixOS boots.

I had this patch sitting for a while, but didn't find the motivation to submit it due to the dodgy license of one of the images which was fixed in https://github.com/AsahiLinux/asahi-plymouth/commit/14f4f7099ad83cf654f6ef75d171dff8efb847e3 for the 0.2 release.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

asahi-plymouth-theme: init at 0.2

asahi-plymouth-theme: init at 0.2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432344
base-commit: de0c5475c4299ab3f15456fcbe232ebf11565ccd
