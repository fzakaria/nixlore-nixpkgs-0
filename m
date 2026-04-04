From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gguf: 8292 -> 8545
Date: Sat, 04 Apr 2026 03:17:14 +0000
Message-ID: <503904.c4186156713@nixpkgs.nixlore.dev>
In-Reply-To: <503904@nixpkgs.nixlore.dev>
References: <503904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503904#issuecomment-4186156713
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503904`
Commit: [`aff243e0199dc08a2d47e12dde461b618e2e4add`](https://github.com/NixOS/nixpkgs/commit/aff243e0199dc08a2d47e12dde461b618e2e4add) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aff243e0199dc08a2d47e12dde461b618e2e4add..pull/503904/head))
Merge: [`e593476fd8b1ab628a0bd96fb6770180b2add1d4`](https://github.com/NixOS/nixpkgs/commit/e593476fd8b1ab628a0bd96fb6770180b2add1d4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23969828316

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503904-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/85ckysalg1ljr8i8yn28xbva85pk8w0y-python3.13-gguf-8545 \
  /nix/store/8n0iync7ach2x9xnfz339sl855q599ld-python3.13-gguf-8545-dist \
  /nix/store/nad0mmi0k0zdl9ik6w1zc0bqr4gbrvs7-python3.14-gguf-8545 \
  /nix/store/pbs2ifap9i4lm8c5ylj8ypnl8l0qdk9d-python3.14-gguf-8545-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503904-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dc2d3zl92ca96asgcmq4w7w62s0rcln2-python3.13-gguf-8545 \
  /nix/store/7drsn4k07z5k7f4ja903i1zpdj8lssga-python3.13-gguf-8545-dist \
  /nix/store/gp8x9p2p1650fagaxab5v5wj4sy1n1ja-python3.14-gguf-8545 \
  /nix/store/ap1vcmdnnycx49wx6i8f8148lgag5k56-python3.14-gguf-8545-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503904-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m4gfwbp3dzaikihhkh933kdinp34fdmk-python3.13-gguf-8545 \
  /nix/store/lfpzi04k07jlb04fkbz94d9crg1gs34i-python3.13-gguf-8545-dist \
  /nix/store/g78rv1230kc65p4vkbxaf6waffm39r5q-python3.14-gguf-8545 \
  /nix/store/l9hvxsqj3laami0bwzp8jippizicjpf9-python3.14-gguf-8545-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503904-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/acambpsmc8j4z72a4p13i0najx83ncc1-python3.13-gguf-8545 \
  /nix/store/ipy4nhzj61d2wwqw1r022ifgv9v3bxxn-python3.13-gguf-8545-dist \
  /nix/store/4rddnz2fkvpbvvdnqc97vzximxrqjxcr-python3.14-gguf-8545 \
  /nix/store/4sb4ia5x8dfgqr9az2rg4q8pf96q7cvf-python3.14-gguf-8545-dist
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 4 packages built:

- python313Packages.gguf
- python313Packages.gguf.dist
- python314Packages.gguf
- python314Packages.gguf.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=4&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.gguf
- python313Packages.gguf.dist
- python314Packages.gguf
- python314Packages.gguf.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.gguf
- python313Packages.gguf.dist
- python314Packages.gguf
- python314Packages.gguf.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.gguf
- python313Packages.gguf.dist
- python314Packages.gguf
- python314Packages.gguf.dist
