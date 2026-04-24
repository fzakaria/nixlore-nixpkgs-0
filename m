From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mne: 1.11.0 -> 1.12.0
Date: Fri, 24 Apr 2026 13:16:00 +0000
Message-ID: <509150.c4313475490@nixpkgs.nixlore.dev>
In-Reply-To: <509150@nixpkgs.nixlore.dev>
References: <509150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509150#issuecomment-4313475490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509150`
Commit: [`4a70dd791a2886e687258efc49ae5c830e87cfdc`](https://github.com/NixOS/nixpkgs/commit/4a70dd791a2886e687258efc49ae5c830e87cfdc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a70dd791a2886e687258efc49ae5c830e87cfdc..pull/509150/head))
Merge: [`9bfd81c62c07dfacb24335b85c5326a96b0fd9bd`](https://github.com/NixOS/nixpkgs/commit/9bfd81c62c07dfacb24335b85c5326a96b0fd9bd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24890388219

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509150-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gk422z1bmsyd064hx8r12ysik0w9i84i-python3.13-mne-1.12.0 \
  /nix/store/sd96g6grk96n16mrkchaif69gx2867z3-python3.13-mne-1.12.0-dist \
  /nix/store/w2hfa53pdj9ibh6k6xb8r5d7x95m74xc-python3.14-mne-1.12.0 \
  /nix/store/g6xsnamzcazlllikxgcl2h8h2zgdk15y-python3.14-mne-1.12.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509150-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r8b5i9xw4nsxivl612k37f0bhxnazkdh-python3.13-mne-1.12.0 \
  /nix/store/2x5gh07dj6gkca6cd95wvjaxmvf6yx5n-python3.13-mne-1.12.0-dist \
  /nix/store/jkrs95qxqnmhapgrsd2xrscahappwynl-python3.14-mne-1.12.0 \
  /nix/store/4kjink1im9k9v10xhmy8yqn29i2372m9-python3.14-mne-1.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509150-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mv4pjwk18yyfmz605xcry6j71s7j3iyk-python3.13-mne-1.12.0 \
  /nix/store/89hlnwmklmkfyyc3nv7vvnjjpaxc53r9-python3.13-mne-1.12.0-dist \
  /nix/store/a9dpkqj0r9r0zhizc7pjm344fd7bk4d6-python3.14-mne-1.12.0 \
  /nix/store/pzf9cj1qzby2a3jqg6nz7aqszkr98hx5-python3.14-mne-1.12.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist

---

Error logs: `aarch64-linux`

python313Packages.mne
<pre>SKIPPED [1] mne/viz/tests/test_3d.py:1148: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_3d.py:1183: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_3d_mpl.py:156: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_epochs.py:427: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_epochs.py:434: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_evoked.py:626: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_misc.py:146: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_misc.py:283: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_misc.py:315: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_proj.py:17: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_raw.py:762: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_raw.py:772: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_raw.py:949: Qt API None has version None but pyqtgraph needs &gt;= 5.12!
SKIPPED [1] mne/viz/tests/test_topomap.py:137: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:714: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:787: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:800: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:806: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_ui_events.py:35: Requires testing dataset
= 1 failed, 2378 passed, 1059 skipped, 632 deselected, 7 xfailed in 301.80s (0:05:01) =</pre>

python314Packages.mne
<pre>SKIPPED [1] mne/viz/tests/test_3d.py:1148: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_3d.py:1183: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_3d_mpl.py:156: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_epochs.py:427: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_epochs.py:434: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_evoked.py:626: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_misc.py:146: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_misc.py:283: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_misc.py:315: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_proj.py:17: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_raw.py:762: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_raw.py:772: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_raw.py:949: Qt API None has version None but pyqtgraph needs &gt;= 5.12!
SKIPPED [1] mne/viz/tests/test_topomap.py:137: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:714: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:787: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:800: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_topomap.py:806: Requires testing dataset
SKIPPED [1] mne/viz/tests/test_ui_events.py:35: Requires testing dataset
= 1 failed, 2377 passed, 1059 skipped, 633 deselected, 7 xfailed in 319.48s (0:05:19) =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.mne
- python313Packages.mne.dist
- python314Packages.mne
- python314Packages.mne.dist
