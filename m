From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncer: 0.0.8 -> 0.0.9
Date: Fri, 03 Oct 2025 08:22:00 +0000
Message-ID: <448169.c3364742298@nixpkgs.nixlore.dev>
In-Reply-To: <448169@nixpkgs.nixlore.dev>
References: <448169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448169#issuecomment-3364742298
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448169`
Commit: [`2468a779005dbdf1cf229ca3aedc010473876e83`](https://github.com/NixOS/nixpkgs/commit/2468a779005dbdf1cf229ca3aedc010473876e83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2468a779005dbdf1cf229ca3aedc010473876e83..pull/448169/head))
Merge: [`ee0a0a065a04840e8ea4e7ac0842150540115092`](https://github.com/NixOS/nixpkgs/commit/ee0a0a065a04840e8ea4e7ac0842150540115092)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18216610962

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448169-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6s0xr5bqhps6y1zx3q1dqckv8qym0h64-python3.12-asyncer-0.0.9 \
  /nix/store/i3ylwp4k6kkrvsmj1nybkg4ajmjxyzl7-python3.12-asyncer-0.0.9-dist \
  /nix/store/x32xgxiy94c758w3rcqa87g0dwxbkfdz-python3.13-asyncer-0.0.9 \
  /nix/store/nn61xz3isj75bhbdg70vr565j7jdva25-python3.13-asyncer-0.0.9-dist \
  /nix/store/yx0pz8pgxgxfsq4jwbgmz0hw52yb2zlv-python3.13-rembg-2.0.67 \
  /nix/store/hsxym93h5wrxbq2a73snm1f9wa5rkg9z-python3.13-rembg-2.0.67-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448169-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b0c05jyl5p6w275jqf8fhzm28qmpabfc-python3.12-asyncer-0.0.9 \
  /nix/store/idqflpjr342dazm5i7ngs1zkva1qhz5v-python3.12-asyncer-0.0.9-dist \
  /nix/store/zr8xpc3k3kgfa5bpjcd4w2k6wasqcfxw-python3.13-asyncer-0.0.9 \
  /nix/store/dqlada148xsag8hja699mva8a6rd9jkd-python3.13-asyncer-0.0.9-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448169-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qkwk4kybqjn3frrw395fqb5qc09cf5cz-python3.12-asyncer-0.0.9 \
  /nix/store/f4d20av4kppdchsypyz6vsvpad2allr9-python3.12-asyncer-0.0.9-dist \
  /nix/store/lax0i5i5lx0ys7qji3kghxm47rdwxg4h-python3.13-asyncer-0.0.9 \
  /nix/store/3bz5lwd7kgdm8ch0slb6d3ql90gb7wrl-python3.13-asyncer-0.0.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-448169-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w2ywshh2ligvsgw4yanszzmkj84w7h6x-python3.12-asyncer-0.0.9 \
  /nix/store/m9bplix1qafw7vb7xrc84r6bkn1ip3y7-python3.12-asyncer-0.0.9-dist \
  /nix/store/6vr1wfpk6j2zfhjb4zv8bmhcah17ap6j-python3.13-asyncer-0.0.9 \
  /nix/store/fagnqk11fj5n1qfmy1qhhyg11l2xfgwn-python3.13-asyncer-0.0.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist
- rembg
- rembg.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.asyncer
- python312Packages.asyncer.dist
- python313Packages.asyncer
- python313Packages.asyncer.dist
