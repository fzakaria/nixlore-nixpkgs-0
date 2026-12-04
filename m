From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xrdp: 0.10.6.1 -> 0.10.7
Date: Fri, 04 Dec 2026 15:24:37 +0000
Message-ID: <597542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597542
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.7

The `SessionSockDirGroup` doesn't need to be changed anymore, since that's now the default (see also the release notes on no longer running as root).

The release notes mention the following:
> Breaking change. The xrdp daemon can no longer run as root. During package installation, create the non-privileged user and group (e.g. xrdp:xrdp) to run the xrdp daemon under, or make other arrangements to achieve this

But we're already doing that in the nixos module for xrdp.

As always, there is also a pretty huge list of CVEs fixed in this release:
[CVE-2026-54667](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-gg96-2xx4-74mq)
[CVE-2026-54669](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-4c86-mwc9-88c2)
[CVE-2026-69161](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-p5ww-6v77-pvqh)
[CVE-2026-69162](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-2rr2-254h-wq23)
[CVE-2026-69163](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-475x-gj9c-8rr9)
[CVE-2026-69164](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-pqqf-8qrp-7q55)
[CVE-2026-69165](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-222r-3jqf-p7jm)
[CVE-2026-69166](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-qgj7-pvq2-f4jr)
[CVE-2026-69167](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-qrj7-vqqp-76q8)
[CVE-2026-69168](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-rpv2-9wg5-vm6h)
[CVE-2026-69169](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-hx5m-g763-j33x)
[CVE-2026-69170](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-jvvw-v2q8-8x72)
[CVE-2026-69171](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-44q6-p7g6-m5vp)
[CVE-2026-69172](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-27vx-5rpv-f5hh)
[CVE-2026-69173](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-6qcp-89fq-g9f7)
[CVE-2026-69174](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-w2q8-jr4w-8r57)
[CVE-2026-69175](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-qhpx-hf87-q668)
[CVE-2026-69176](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-7mwx-58h4-7frg)
[CVE-2026-76814](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-5284-rgfh-4w63)
[CVE-2026-77589](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-jcgj-jgwr-63hv)
[CVE-2026-77590](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-9ch4-79wr-f5c6)
[CVE-2026-77591](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-hj7c-hhmr-pvf7)
[CVE-2026-77592](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-7rgc-cjh7-g8f5)
[CVE-2026-77593](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-jhmv-jhg2-425m)
[CVE-2026-77598](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-528w-3gq5-9j2h)
[CVE-2026-79922](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-6wmm-h7jp-jm9m)
[CVE-2026-79923](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-6rm3-mrhf-fp6g)
[CVE-2026-79924](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-pg2j-23p5-p2jw)
[CVE-2026-79925](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-63fm-pw23-742x)
[CVE-2026-79926](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-88h8-6wmp-prww)
[CVE-2026-79927](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-c926-qhj2-9hm9)
[CVE-2026-79928](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-72g7-fgfh-fc89)
[CVE-2026-79929](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-cmqq-hm7w-xc5g)
[CVE-2026-79931](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-h6mf-4vxq-5vg8)
[CVE-2026-79932](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-xc97-426m-77g3)
[CVE-2026-79933](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-79jq-r7qp-8cpx)
[CVE-2026-79934](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-5w98-955w-crvj)
[CVE-2026-79935](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-hqgp-rp7m-fc96)
[CVE-2026-79936](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-cwg8-fmmx-fqx9)
[CVE-2026-79937](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-7h2h-7frr-fpwg)
[CVE-2026-81169](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-g3pg-fxr8-356p)
[CVE-2026-81170](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-8h29-j5f6-f5j2)
[CVE-2026-81171](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-m4qv-wr9r-xpjr)
[GHSA-3rww-h298-82rx](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-3rww-h298-82rx)
[GHSA-4f65-7399-xj6j](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-4f65-7399-xj6j)
[GHSA-6w94-9fjm-2x39](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-6w94-9fjm-2x39)
[GHSA-8cr2-vv4g-h23f](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-8cr2-vv4g-h23f)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597542
base-commit: 1bd4520c8a42396003de0464d5105e0f1cae7f35
