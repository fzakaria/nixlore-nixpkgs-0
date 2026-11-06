From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wadler-lindig: 0.1.7 -> 0.1.8
Date: Fri, 06 Nov 2026 18:33:32 +0000
Message-ID: <584063.c6692421337@nixpkgs.nixlore.dev>
In-Reply-To: <584063@nixpkgs.nixlore.dev>
References: <584063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584063#issuecomment-6692421337
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584063`
Commit: `906da97fc7cfb4fc121fea99c3926650ffff3591`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.lineax
- python314Packages.optimistix

  ✅ 29 packages built:

- python313Packages.jaxtyping
- python313Packages.equinox
- python313Packages.lineax
- python313Packages.optimistix
- python313Packages.paramax
- python313Packages.native-sparse-attention-pytorch
- python314Packages.jaxtyping
- python313Packages.flowmc
- python314Packages.paramax
- python313Packages.wadler-lindig
- python314Packages.native-sparse-attention-pytorch
- python314Packages.wadler-lindig
- python313Packages.ax-platform
- python313Packages.daft
- python314Packages.equinox
- python314Packages.torchio
- python313Packages.torchio
- python314Packages.flowmc
- python313Packages.bambi
- python313Packages.flowjax
- python313Packages.orbax-export
- python313Packages.torchlensmaker
- python314Packages.torchlensmaker
- python313Packages.botorch
- python313Packages.syne-tune
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python314Packages.daft

---
### `aarch64-linux`

  ✅ 29 packages built:

- python313Packages.jaxtyping
- python313Packages.equinox
- python313Packages.paramax
- python313Packages.wadler-lindig
- python313Packages.lineax
- python313Packages.optimistix
- python314Packages.optimistix
- python314Packages.wadler-lindig
- python314Packages.paramax
- python314Packages.jaxtyping
- python314Packages.lineax
- python314Packages.equinox
- python313Packages.flowjax
- python313Packages.torchlensmaker
- python313Packages.ax-platform
- python313Packages.daft
- python313Packages.syne-tune
- python313Packages.nutpie
- python313Packages.botorch
- python313Packages.flowmc
- python314Packages.native-sparse-attention-pytorch
- python314Packages.flowmc
- python314Packages.daft
- python313Packages.bambi
- python313Packages.native-sparse-attention-pytorch
- python314Packages.torchlensmaker
- python313Packages.optuna-dashboard
- python313Packages.orbax-export
- python313Packages.numpyro

---
### `aarch64-darwin`

  ✅ 21 packages built:

- python313Packages.wadler-lindig
- python314Packages.wadler-lindig
- python314Packages.jaxtyping
- python313Packages.jaxtyping
- python314Packages.optimistix
- python314Packages.lineax
- python313Packages.equinox
- python313Packages.paramax
- python314Packages.paramax
- python313Packages.lineax
- python313Packages.optimistix
- python314Packages.equinox
- python314Packages.native-sparse-attention-pytorch
- python314Packages.torchlensmaker
- python313Packages.native-sparse-attention-pytorch
- python313Packages.torchlensmaker
- python313Packages.flowmc
- python313Packages.daft
- python313Packages.orbax-export
- python314Packages.daft
- python314Packages.flowmc

---

python314Packages.lineax
<pre>plugins: jaxtyping-0.3.11
collecting ...
collected 4 items

tests/test_lsmr.py ..ss                                                  [100%]

========================= 2 passed, 2 skipped in 0.67s =========================
============================= test session starts ==============================
platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: jaxtyping-0.3.11
collecting ...
collected 168 items

tests/test_jvp_jvp1.py ................................................. [ 29%]
........................................................................ [ 72%]
...............................................                          [100%]

======================= 168 passed in 406.20s (0:06:46) ========================</pre>
