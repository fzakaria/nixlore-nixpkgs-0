From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpu-burn: 0-unstable-2025-11-04 -> 0-unstable-2026-05-27
Date: Wed, 27 May 2026 09:00:37 +0000
Message-ID: <524738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524738
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Tested locally:
```
❯ /nix/store/7wkgmf9dg5wrbrq1xin5m060jbaq3csc-gpu-burn-0-unstable-2026-05-27/bin/gpu_burn
Run length not specified in the command line. Using compare file: /nix/store/7wkgmf9dg5wrbrq1xin5m060jbaq3csc-gpu-burn-0-unstable-2026-05-27/share/compare.fatbin
Burning for 10 seconds.
GPU 0: NVIDIA GeForce RTX 3060 (UUID: GPU-7d08a1e6-4634-499f-d58a-91bf77137f69)
cuInit returned 0 (no error)
Initialized device 0 with 11904 MB of memory (10618 MB available, using 9556 MB of it), using FLOATS
Results are 268435456 bytes each, thus performing 35 iterations
40.0%  proc'd: 35 (8930 Gflop/s)   errors: 0   temps: 54 C
        Summary at:   Wed May 27 11:07:33 AM CEST 2026

80.0%  proc'd: 70 (9391 Gflop/s)   errors: 0   temps: 67 C
        Summary at:   Wed May 27 11:07:37 AM CEST 2026

100.0%  proc'd: 70 (9391 Gflop/s)   errors: 0   temps: 67 C
        Summary at:   Wed May 27 11:07:39 AM CEST 2026

100.0%  proc'd: 105 (9360 Gflop/s)   errors: 0   temps: 70 C
Killing processes with SIGTERM (soft kill)
Freed memory for dev 0
Uninitted cublas
done

Tested 1 GPUs:
        GPU 0: OK
```

cc @NixOS/cuda-maintainers

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524738
base-commit: 17073ba2b6c88bc67c2bdd0332e7e7aa8c71d616
