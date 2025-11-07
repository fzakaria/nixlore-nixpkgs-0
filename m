From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmountcore: 1.1.2 -> 1.2.0; ratarmount: 1.1.2 -> 1.2.0
Date: Fri, 07 Nov 2025 07:59:38 +0000
Message-ID: <459393.c3501177228@nixpkgs.nixlore.dev>
In-Reply-To: <459393@nixpkgs.nixlore.dev>
References: <459393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459393#issuecomment-3501177228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459393`
Commit: [`68e781d66170e63ba3aebacd744ed6652e712f98`](https://github.com/NixOS/nixpkgs/commit/68e781d66170e63ba3aebacd744ed6652e712f98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68e781d66170e63ba3aebacd744ed6652e712f98..pull/459393/head))
Merge: [`3212519855f73d86fee04617d1a9fc5cef71f8b8`](https://github.com/NixOS/nixpkgs/commit/3212519855f73d86fee04617d1a9fc5cef71f8b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19161378769

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459393-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1kbxq8f362z92b2r4i87pmlx745icbxn-python3.12-ratarmountcore-1.2.0 \
  /nix/store/v4wl3fr0am1kxqs7dkp2kqxgh92swqk9-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/s0x8qmvaiaqv2zh1gfnzaa6fmbvk31w1-python3.13-ratarmountcore-1.2.0 \
  /nix/store/g3wj98snsxzla05kswp2f1ylm9jpkkxm-python3.13-ratarmountcore-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459393-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bphlgb3zb0i0pwknmls9yc9kxlgi9fni-python3.12-ratarmountcore-1.2.0 \
  /nix/store/b05f5y6fwjkn1h2v02cnpchnkf0jcrp1-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/1w52zh0x30hrxxa4h25i29rj6wlk6bhv-python3.13-ratarmountcore-1.2.0 \
  /nix/store/c5ajvhry7ggf6nyhiwbydhmmx55i67ny-python3.13-ratarmountcore-1.2.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459393-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pap8qibhgxwq5p76sad7qh3m5khvaz6a-python3.12-ratarmountcore-1.2.0 \
  /nix/store/ydkl20441za9j5mm9r50yjq11jj6cf8s-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/7p02930zmc6vfxcjz7yl8g5qjmckx32p-python3.13-ratarmountcore-1.2.0 \
  /nix/store/v4qyyilx920m9s3hbdcjviir7d06r12d-python3.13-ratarmountcore-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459393-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2q4zx7b2yjacadndjr0qk1f64yd14qhh-python3.12-ratarmountcore-1.2.0 \
  /nix/store/z1smd4c85xbk5ir9mdrgc4x1f53ac9cs-python3.12-ratarmountcore-1.2.0-dist \
  /nix/store/llvrm2c0gdibrnln0h8xhp9jlxc6zxj3-python3.13-ratarmountcore-1.2.0 \
  /nix/store/mj90nzb4scwcps2v2qw9p3f628sbbzhd-python3.13-ratarmountcore-1.2.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---

Error logs: `x86_64-linux`

python312Packages.ratarmount
<pre>adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/build/ratarmount-1.1.2/dist /build/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/build/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - ratarmountcore~=0.9.0 not satisfied by version 0.10.0
  - mfusepy not installed</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---

Error logs: `aarch64-linux`

python312Packages.ratarmount
<pre>adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/build/ratarmount-1.1.2/dist /build/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/build/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - ratarmountcore~=0.9.0 not satisfied by version 0.10.0
  - mfusepy not installed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---

Error logs: `x86_64-darwin`

python312Packages.ratarmount
<pre>adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-41618-2711409595/ratarmount-1.1.2/dist /nix/build/nix-41618-2711409595/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/nix/build/nix-41618-2711409595/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - ratarmountcore~=0.9.0 not satisfied by version 0.10.0
  - mfusepy not installed</pre>

ratarmount
<pre>adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-41618-2711409594/ratarmount-1.1.2/dist /nix/build/nix-41618-2711409594/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/nix/build/nix-41618-2711409594/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - ratarmountcore~=0.9.0 not satisfied by version 0.10.0
  - mfusepy not installed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---

Error logs: `aarch64-darwin`

python312Packages.ratarmount
<pre>adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6336-615757777/ratarmount-1.1.2/dist /nix/build/nix-6336-615757777/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/nix/build/nix-6336-615757777/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - ratarmountcore~=0.9.0 not satisfied by version 0.10.0
  - mfusepy not installed</pre>

ratarmount
<pre>adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6336-615757776/ratarmount-1.1.2/dist /nix/build/nix-6336-615757776/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/nix/build/nix-6336-615757776/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - ratarmountcore~=0.9.0 not satisfied by version 0.10.0
  - mfusepy not installed</pre>
