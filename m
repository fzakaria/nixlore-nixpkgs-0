From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katriawm: 26.03 -> 26.08
Date: Fri, 23 Oct 2026 19:57:44 +0000
Message-ID: <541233.c6373557107@nixpkgs.nixlore.dev>
In-Reply-To: <541233@nixpkgs.nixlore.dev>
References: <541233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541233#issuecomment-6373557107
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 541233`
Commit: [`3fae8b9a197dc02732c461247fe8dfb15b482fbf`](https://github.com/NixOS/nixpkgs/commit/3fae8b9a197dc02732c461247fe8dfb15b482fbf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fae8b9a197dc02732c461247fe8dfb15b482fbf..pull/541233/head))
Merge: [`0a8e8f2909116a769b65d9f90fe01deae6326c19`](https://github.com/NixOS/nixpkgs/commit/0a8e8f2909116a769b65d9f90fe01deae6326c19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40013284197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sr2c72z4kfryckqs1dmsrn1k45qb23lp-katriawm-26.08 \
  /nix/store/dgmfkpcn1sc70qmh2b42x2gpw9a3c420-katriawm-26.08-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4f69dzq662r8d55ivra0zrlri0p60akd-katriawm-26.08-man \
  /nix/store/3x29kp3fb9l24qddp2fi7adq5rygg57i-katriawm-26.08
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h466j1db09i5avb9h0xbvqnfvwndg6c2-katriawm-26.08 \
  /nix/store/03326wcgvqf4z9j1xnr1gi96fgh7aqc9-katriawm-26.08-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- katriawm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- katriawm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- katriawm
