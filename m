From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] python3Packages.sglang: init at 0.5.12.post1
Date: Thu, 28 May 2026 08:39:32 +0000
Message-ID: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work of this PR has been split for easier reviewing and merging:

- `python3Packages.sglang`
    - `python3Packages.flash-attn-4`: https://github.com/NixOS/nixpkgs/pull/525633
        - `python3Packages.nvidia-cudnn-frontend`: https://github.com/NixOS/nixpkgs/pull/526689
        - `python3Packages.quack-kernels`: https://github.com/NixOS/nixpkgs/pull/526459
    - `python3Packages.flashinfer`: https://github.com/NixOS/nixpkgs/pull/526691
        - `python3Packages.cuda-tile`: https://github.com/NixOS/nixpkgs/pull/526920
            - `dlpack`: https://github.com/NixOS/nixpkgs/pull/526689
    - `python3Packages.sgl-deep-gemm`
    - `python3Packages.sglang-kernel`
    - `python3Packages.smg-grpc-servicer`: https://github.com/NixOS/nixpkgs/pull/528443
        - `python3Packages.smg-grpc-proto`: https://github.com/NixOS/nixpkgs/pull/528443
    - `python3Packages.tilelang`: https://github.com/NixOS/nixpkgs/pull/528303
    - `python3Packages.tokenspeed-mla`: https://github.com/NixOS/nixpkgs/pull/527879
        - `python3Packages.tokenspeed-triton`: https://github.com/NixOS/nixpkgs/pull/527879
            - `tokenspeed-triton-llvm`: https://github.com/NixOS/nixpkgs/pull/527879
    - `python3Packages.torch-memory-saver`: https://github.com/NixOS/nixpkgs/pull/527095
    - `python3Packages.xgrammar`
        - `python3Packages.transformers`: https://github.com/NixOS/nixpkgs/pull/517274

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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/525141
base-commit: f37114b6796ce2fd71d042849a5bfb75d5611ebd
