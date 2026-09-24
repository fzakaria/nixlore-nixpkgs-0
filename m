From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: 153.0.8010.52-1 -> 154.0.8037.57-1
Date: Thu, 24 Sep 2026 21:01:18 +0000
Message-ID: <566642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566642
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same underlying changes as #566380

https://chromereleases.googleblog.com/2026/09/stable-channel-update-for-desktop_0856730748.html

This update includes 108 security fixes.

CVEs:
CVE-2026-95350 CVE-2026-95357 CVE-2026-95339 CVE-2026-95281
CVE-2026-95313 CVE-2026-95349 CVE-2026-95284 CVE-2026-95322
CVE-2026-95329 CVE-2026-95356 CVE-2026-95310 CVE-2026-95301
CVE-2026-95291 CVE-2026-95355 CVE-2026-95315 CVE-2026-95298
CVE-2026-95372 CVE-2026-95324 CVE-2026-95283 CVE-2026-95293
CVE-2026-95274 CVE-2026-95282 CVE-2026-95373 CVE-2026-95277
CVE-2026-95348 CVE-2026-95335 CVE-2026-95338 CVE-2026-95318
CVE-2026-95286 CVE-2026-95365 CVE-2026-95343 CVE-2026-95280
CVE-2026-95304 CVE-2026-95306 CVE-2026-95299 CVE-2026-95351
CVE-2026-95287 CVE-2026-95366 CVE-2026-95382 CVE-2026-95381
CVE-2026-95331 CVE-2026-95297 CVE-2026-95375 CVE-2026-95302
CVE-2026-95362 CVE-2026-95369 CVE-2026-95376 CVE-2026-95359
CVE-2026-95294 CVE-2026-95337 CVE-2026-95346 CVE-2026-95320
CVE-2026-95317 CVE-2026-95345 CVE-2026-95330 CVE-2026-95370
CVE-2026-95303 CVE-2026-95360 CVE-2026-95295 CVE-2026-95276
CVE-2026-95314 CVE-2026-95371 CVE-2026-95353 CVE-2026-95363
CVE-2026-95341 CVE-2026-95354 CVE-2026-95384 CVE-2026-95336
CVE-2026-95290 CVE-2026-95325 CVE-2026-95275 CVE-2026-95374
CVE-2026-95300 CVE-2026-95321 CVE-2026-95323 CVE-2026-95332
CVE-2026-95312 CVE-2026-95344 CVE-2026-95289 CVE-2026-95347
CVE-2026-95311 CVE-2026-95358 CVE-2026-95333 CVE-2026-95307
CVE-2026-95285 CVE-2026-95278 CVE-2026-95327 CVE-2026-95334
CVE-2026-95308 CVE-2026-95292 CVE-2026-95352 CVE-2026-95279
CVE-2026-95367 CVE-2026-95385 CVE-2026-95368 CVE-2026-95319
CVE-2026-95326 CVE-2026-95309 CVE-2026-95361 CVE-2026-95288
CVE-2026-95380 CVE-2026-95342 CVE-2026-95296 CVE-2026-95316
CVE-2026-95328 CVE-2026-95340 CVE-2026-95364 CVE-2026-95305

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566642
base-commit: c8109fcaabbc79b2158b78cf0ce1ed423e1cf886
