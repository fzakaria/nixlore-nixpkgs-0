From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: 152.0.7977.82-1 -> 153.0.8010.36-1
Date: Mon, 14 Sep 2026 19:40:59 +0000
Message-ID: <563310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563310
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same underlying changes as #561739

https://chromereleases.googleblog.com/2026/09/stable-channel-update-for-desktop_0808145027.html

This update includes 230 security fixes. Google is aware that an exploit for CVE-2026-87491 exists in the wild.

CVEs:

CVE-2026-87464 CVE-2026-87488 CVE-2026-87438 CVE-2026-87527
CVE-2026-87628 CVE-2026-87512 CVE-2026-87585 CVE-2026-87444
CVE-2026-87447 CVE-2026-87440 CVE-2026-87633 CVE-2026-87525
CVE-2026-87578 CVE-2026-87517 CVE-2026-87524 CVE-2026-87569
CVE-2026-87554 CVE-2026-87467 CVE-2026-87492 CVE-2026-87520
CVE-2026-87514 CVE-2026-87650 CVE-2026-87596 CVE-2026-87654
CVE-2026-87604 CVE-2026-87621 CVE-2026-87647 CVE-2026-87646
CVE-2026-87500 CVE-2026-87572 CVE-2026-87460 CVE-2026-87542
CVE-2026-87639 CVE-2026-87552 CVE-2026-87651 CVE-2026-87587
CVE-2026-87564 CVE-2026-87498 CVE-2026-87499 CVE-2026-87607
CVE-2026-87558 CVE-2026-87581 CVE-2026-87480 CVE-2026-87612
CVE-2026-87536 CVE-2026-87474 CVE-2026-87504 CVE-2026-87640
CVE-2026-87491 CVE-2026-87478 CVE-2026-87446 CVE-2026-87657
CVE-2026-87434 CVE-2026-87487 CVE-2026-87453 CVE-2026-87588
CVE-2026-87636 CVE-2026-87611 CVE-2026-87606 CVE-2026-87456
CVE-2026-87553 CVE-2026-87658 CVE-2026-87465 CVE-2026-87515
CVE-2026-87547 CVE-2026-87442 CVE-2026-87506 CVE-2026-87433
CVE-2026-87557 CVE-2026-87457 CVE-2026-87503 CVE-2026-87481
CVE-2026-87537 CVE-2026-87471 CVE-2026-87485 CVE-2026-87652
CVE-2026-87582 CVE-2026-87466 CVE-2026-87603 CVE-2026-87615
CVE-2026-87642 CVE-2026-87577 CVE-2026-87449 CVE-2026-87613
CVE-2026-87645 CVE-2026-87443 CVE-2026-87630 CVE-2026-87590
CVE-2026-87450 CVE-2026-87505 CVE-2026-87622 CVE-2026-87540
CVE-2026-87594 CVE-2026-87518 CVE-2026-87589 CVE-2026-87484
CVE-2026-87530 CVE-2026-87550 CVE-2026-87494 CVE-2026-87483
CVE-2026-87454 CVE-2026-87616 CVE-2026-87535 CVE-2026-87644
CVE-2026-87533 CVE-2026-87635 CVE-2026-87641 CVE-2026-87431
CVE-2026-87493 CVE-2026-87625 CVE-2026-87468 CVE-2026-87563
CVE-2026-87510 CVE-2026-87435 CVE-2026-87531 CVE-2026-87637
CVE-2026-87529 CVE-2026-87470 CVE-2026-87586 CVE-2026-87584
CVE-2026-87632 CVE-2026-87528 CVE-2026-87623 CVE-2026-87566
CVE-2026-87638 CVE-2026-87455 CVE-2026-87591 CVE-2026-87526
CVE-2026-87609 CVE-2026-87610 CVE-2026-87626 CVE-2026-87629
CVE-2026-87653 CVE-2026-87634 CVE-2026-87429 CVE-2026-87618
CVE-2026-87614 CVE-2026-87619 CVE-2026-87561 CVE-2026-87598
CVE-2026-87519 CVE-2026-87543 CVE-2026-87522 CVE-2026-87568
CVE-2026-87656 CVE-2026-87511 CVE-2026-87627 CVE-2026-87595
CVE-2026-87592 CVE-2026-87620 CVE-2026-87502 CVE-2026-87448
CVE-2026-87459 CVE-2026-87463 CVE-2026-87546 CVE-2026-87538
CVE-2026-87545 CVE-2026-87617 CVE-2026-87523 CVE-2026-87565
CVE-2026-87597 CVE-2026-87624 CVE-2026-87605 CVE-2026-87490
CVE-2026-87583 CVE-2026-87509 CVE-2026-87473 CVE-2026-87461
CVE-2026-87631 CVE-2026-87469 CVE-2026-87489 CVE-2026-87575
CVE-2026-87571 CVE-2026-87477 CVE-2026-87551 CVE-2026-87608
CVE-2026-87437 CVE-2026-87602 CVE-2026-87601 CVE-2026-87544
CVE-2026-87430 CVE-2026-87593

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563310
base-commit: 654e59351405ac22199fbf069bb89c2d9cc4191c
