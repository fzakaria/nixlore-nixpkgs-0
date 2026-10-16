From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainers: remove benaryorg
Date: Fri, 16 Oct 2026 16:44:55 +0000
Message-ID: <574904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574904
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At time of writing the DNS record of github.com does not consistently resolve to `140.82.121.3`. Instead it does also resolve to `20.26.156.215` depending on which DNS server you ask.

The problem is that while `140.82.112.0/20` originates from AS36459 (`GITHU`), `20.0.0.0/11` does not. With the shift of address, the entity responsible is AS8075 (`MSFT`).

The strong dependency on Microslop has long been an issue for me, however with this blatant switch, I see myself forced to depart GitHub for all intents and purposes. While other migration efforts are ongoing, I figure this one would best be made known early so other maintainers are aware of this ASAP. More practically, my personal workspace and network are completely cut off from AS8075, making it dependent on the DNS response mentioned above whether *github.com* even loads in my browser to begin with. I am thus unable to meaningfully use the platform in any way.

If NixOS and/or nixpkgs ever migrate to a platform that would permit my participation again, feel free to reach out.

---

Above is the commit message verbatim.
In a sense it's funny that GitHub managed to move to Microsoft before they managed to provide an IPv6 endpoint for github.com, which was and continues to be a pain for a lot of people.

Anyway, the reason for this PR of course has a similar effect on all my other open PRs:

- Closes #513741
- Closes #509666
- Closes #406339
- Closes #347524

Also a quick ping to @nh2 since I will no longer be maintaining *ceph* (though I'll probably still carry patches in my own infrastructure from time to time).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574904
base-commit: 220760e4f30e5469c0afd81e47472da5fd1716e9
