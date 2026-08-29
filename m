From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.1 -> 1.3.2
Date: Sat, 29 Aug 2026 18:10:43 +0000
Message-ID: <557761.c5464034014@nixpkgs.nixlore.dev>
In-Reply-To: <557761@nixpkgs.nixlore.dev>
References: <557761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557761#issuecomment-5464034014
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 557761`
Commit: [`6b578c3dd672a2f4fc81225f8275661fdf3c8336`](https://github.com/NixOS/nixpkgs/commit/6b578c3dd672a2f4fc81225f8275661fdf3c8336) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b578c3dd672a2f4fc81225f8275661fdf3c8336..pull/557761/head))
Merge: [`0c752db654b8103dbe70835db269e94aa6163ded`](https://github.com/NixOS/nixpkgs/commit/0c752db654b8103dbe70835db269e94aa6163ded)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33267190070/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5rvx2dqd5kznxbg685xjpmi4yii2xgh3-passage-1.7.4a2 \
  /nix/store/b8mq9lqr30vlmx661xhp0cwvhyns29p6-age-1.3.2 \
  /nix/store/a5xrjm238sshhnr7vf258n8ly5jfamzv-age-plugin-tpm-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1yvwcr15y1invz8pfbclqfrihl4a5hii-age-plugin-tpm-1.0.1 \
  /nix/store/2z6djnq7msn2hzbk8xxp4h61w8yxb1d1-passage-1.7.4a2 \
  /nix/store/8nw496vnsp9rkwm2gsj6br0smbwfwrzq-age-1.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6pmmbq3dgy8x515vmh2lmypa4c9h6w1z-age-1.3.2 \
  /nix/store/z1732zf9k9jbcbsy9c2q8j4z259h4zzd-age-plugin-tpm-1.0.1 \
  /nix/store/ir65mxn9pibhdwa07ign9hgf89fxcgf2-passage-1.7.4a2
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage
