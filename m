From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpledbus: 1.0.0 -> 1.2.0
Date: Fri, 09 Oct 2026 11:33:25 +0000
Message-ID: <551052.c6080029263@nixpkgs.nixlore.dev>
In-Reply-To: <551052@nixpkgs.nixlore.dev>
References: <551052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551052#issuecomment-6080029263
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 551052`
Commit: [`83ab69045e58a5f4491e43a2f2adaa195b79fd32`](https://github.com/NixOS/nixpkgs/commit/83ab69045e58a5f4491e43a2f2adaa195b79fd32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83ab69045e58a5f4491e43a2f2adaa195b79fd32..pull/551052/head))
Merge: [`82e41cb81aeb9cbfb78327af7a0f85fa1c4b86be`](https://github.com/NixOS/nixpkgs/commit/82e41cb81aeb9cbfb78327af7a0f85fa1c4b86be)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37924103210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/fv619x47zx5z6n14jaamhr6yvgycsnlg-simpledbus-1.2.0-dev \
  /nix/store/cnjxi5kvpwhj52si6dbhsy21538hrl9f-zmkbatx-1.0.1 \
  /nix/store/f7c4x88ji5ccqqrwiazgi0kwgpiqfjkf-simpledbus-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/d1wv364bnbvj06zq6kwbb74ry1ykvl2i-zmkbatx-1.0.1 \
  /nix/store/p9pg4kln4h6g82qam3cvg9scl0ah2v66-simpledbus-1.2.0-dev \
  /nix/store/g26kp3bip1w7px89ykg3dw0ccfv9dlzs-simpledbus-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- simpledbus
- zmkbatx
