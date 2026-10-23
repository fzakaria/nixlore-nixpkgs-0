From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.5.6 -> 6.5.8
Date: Fri, 23 Oct 2026 05:35:16 +0000
Message-ID: <577669.c6358211832@nixpkgs.nixlore.dev>
In-Reply-To: <577669@nixpkgs.nixlore.dev>
References: <577669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577669#issuecomment-6358211832
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 577669`
Commit: [`67410e86f51acc59ef20aee882e6310cfcdc7030`](https://github.com/NixOS/nixpkgs/commit/67410e86f51acc59ef20aee882e6310cfcdc7030) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67410e86f51acc59ef20aee882e6310cfcdc7030..pull/577669/head))
Merge: [`ae684d0c104f6cc34ba00e8d6473620b2d5d36fe`](https://github.com/NixOS/nixpkgs/commit/ae684d0c104f6cc34ba00e8d6473620b2d5d36fe)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39905203445/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zmbv9qx8njd00n2sy72sgw83crl4v60z-armitage-1.0-unstable-2022-12-05 \
  /nix/store/rbsgmqz87f0z7rdzn0km1v98gmw4bm82-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/pxcr5i7zw5464d4pslkhj2mq3afwjzcm-social-engineer-toolkit-8.0.3 \
  /nix/store/a0mn7cl10vhb7gcq7ll269y87inh5acy-metasploit-framework-6.5.8 \
  /nix/store/l5m2z6xdbfwrwb4gir8629p7cdnb0bk0-msfpc-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6mvgf0cfkld5j76z24aclw0lxs9nmhgj-msfpc-1.4.5 \
  /nix/store/y42j44lrz5696yhx0d86kmxr9md36s0b-metasploit-framework-6.5.8 \
  /nix/store/y0q0pvkg34wsqxp4zil6wr2zsj49rab6-nmapautomator-0-unstable-2021-04-10 \
  /nix/store/hj2n33d5w8jh9rcbs38ids1gjw16jp6q-armitage-1.0-unstable-2022-12-05 \
  /nix/store/25yffz179pyznflr4dbwsm9ifl06gddc-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/g1rk5q2rg0907q7xf2y7vbfk3qha69kb-metasploit-framework-6.5.8 \
  /nix/store/djvyrbwqgczx5cjqgxpxvflp8pq3z60c-armitage-1.0-unstable-2022-12-05 \
  /nix/store/f2xyc3wxhl04n884jf3lx25z3ywd9zx6-msfpc-1.4.5 \
  /nix/store/nr2kr7cbk2prp7lxwhfysbj8074qzcn5-social-engineer-toolkit-8.0.3 \
  /nix/store/lfm5h8528c57cvgdxvagcw8rsldjd4gz-nmapautomator-0-unstable-2021-04-10
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- metasploit
- nmapautomator
- msfpc
- armitage
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 5 packages built:

- armitage
- metasploit
- msfpc
- nmapautomator
- social-engineer-toolkit
