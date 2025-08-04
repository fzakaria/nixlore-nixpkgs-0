From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.125.0 -> 1.127.0
Date: Mon, 04 Aug 2025 05:22:55 +0000
Message-ID: <429956.c3149163433@nixpkgs.nixlore.dev>
In-Reply-To: <429956@nixpkgs.nixlore.dev>
References: <429956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429956#issuecomment-3149163433
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will look into what is failing on x86_64-darwin when I have some time.

## `nixpkgs-review` result for [#429956](https://github.com/NixOS/nixpkgs/pull/429956)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429956`

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/16711268517

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- circt
- circt.dev
- circt.lib

---

Error logs: `x86_64-darwin`

circt
<pre>Testing:  0.. 10.. 20.. 30.. 40.. 50.. 60.. 70.. 80.. 90..
********************
Failed Tests (4):
  CIRCT :: firld/basic-linking.mlir
  CIRCT :: firld/link-annos.mlir
  CIRCT :: firld/mangle-annos.mlir
  CIRCT :: firld/mangle-om.mlir

Testing Time: 177.16s

Total Discovered Tests: 981
  Excluded         :  31 (3.16%)
  Unsupported      :  21 (2.14%)
  Passed           : 920 (93.78%)
  Expectedly Failed:   5 (0.51%)
  Failed           :   4 (0.41%)
FAILED: test/CMakeFiles/check-circt /nix/build/nix-build-circt-1.126.0.drv-4329-4053769577/source/build/test/CMakeFiles/check-circt
cd /nix/build/nix-build-circt-1.126.0.drv-4329-4053769577/source/build/test && /nix/store/xpfyayff0449p3vgcfcbf50z6rgdc1cm-python3-3.13.5-env/bin/python3.13 /nix/store/flshz2fq1z42cc9gsdcphpvq8cphcw43-python3.13-lit-18.1.8/bin/.lit-wrapped -sv /nix/build/nix-build-circt-1.126.0.drv-4329-4053769577/source/build/test
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib
