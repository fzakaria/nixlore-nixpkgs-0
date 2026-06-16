From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amule: 2.3.3 -> 3.0.0; amule-cmd: init at 3.0.0
Date: Tue, 16 Jun 2026 07:23:38 +0000
Message-ID: <530259.c4715998013@nixpkgs.nixlore.dev>
In-Reply-To: <530259@nixpkgs.nixlore.dev>
References: <530259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530259#issuecomment-4715998013
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 530259`
Commit: [`0b98535c022eb020b133cd2455bde6900e0de473`](https://github.com/NixOS/nixpkgs/commit/0b98535c022eb020b133cd2455bde6900e0de473) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b98535c022eb020b133cd2455bde6900e0de473..pull/530259/head))
Merge: [`77c149df63ec0efd33d19d32902a7434d7dfea5e`](https://github.com/NixOS/nixpkgs/commit/77c149df63ec0efd33d19d32902a7434d7dfea5e)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/27600181858/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/kfbl0jxymn4ndz1gajy7z05625f0bfnk-amule-daemon-3.0.0 \
  /nix/store/nybzdxgvlszn0sf0akqsprd0q6p3xplf-amule-gui-3.0.0 \
  /nix/store/m11k66ajgfxlb8qyw4fxadjkjbr1rxxq-amule-cmd-3.0.0 \
  /nix/store/zzh9xcviy93r92vv9y07q3pi6328aivb-amule-3.0.0 \
  /nix/store/4vg6v1q3fjng181b63qa28sgja18b9ls-amule-web-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/3l3fdv0l3vahdrjfsglzb27pgn9y55gi-amule-daemon-3.0.0 \
  /nix/store/dsww9zk37xp1pzzqn580f9pmqmf26z1q-amule-3.0.0 \
  /nix/store/zzwsmgb6c8jlbldf1fd4k637pz47pp15-amule-web-3.0.0 \
  /nix/store/nlgdvhrcnz82i5bhavms9r8d68kb75s3-amule-cmd-3.0.0 \
  /nix/store/4q430l26mc50431xxjnr5a7rzlpxjk31-amule-gui-3.0.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/1b6n3mxhl2dj57yyq0snivzhlcnnin0v-amule-3.0.0 \
  /nix/store/pbxaxw987vwzar9y2nnnf64fcv59kbzl-amule-daemon-3.0.0 \
  /nix/store/sw8smdbnaqva6sa7iajpk8jr2va63grn-amule-gui-3.0.0 \
  /nix/store/fyrwv7kz18igfjmmcv57fxagj8kvnd9d-amule-cmd-3.0.0 \
  /nix/store/jzjj4r0d9bzn7lqdfgx9ipfryw9b23rf-amule-web-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/z8abh062cg5y3hsvbipq0rigv226w8k1-amule-web-3.0.0 \
  /nix/store/jky54bi7bqz029wan1yyc69cjh3xms8z-amule-cmd-3.0.0 \
  /nix/store/iqnfhpwnz0c419xhxqps77g38s6rb3qq-amule-daemon-3.0.0 \
  /nix/store/c04j3i6p7njlrb1w9630s021ws70qg6n-amule-gui-3.0.0 \
  /nix/store/6klj6wj6zckdhv1ps3bnnfpdn7r8pg53-amule-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- amule
- amule-cmd
- amule-daemon
- amule-gui
- amule-web
