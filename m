From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amule: 2.3.3 -> 3.0.0; amule-cmd: init at 3.0.0
Date: Fri, 19 Jun 2026 15:16:53 +0000
Message-ID: <530259.c4752774528@nixpkgs.nixlore.dev>
In-Reply-To: <530259@nixpkgs.nixlore.dev>
References: <530259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530259#issuecomment-4752774528
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 530259`
Commit: [`c120b84355713c6e9e46f1f4b9266e15d7d5d358`](https://github.com/NixOS/nixpkgs/commit/c120b84355713c6e9e46f1f4b9266e15d7d5d358) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c120b84355713c6e9e46f1f4b9266e15d7d5d358..pull/530259/head))
Merge: [`ce9097ba7fe3af8dc6c3c6d941cfd779c9b41ad3`](https://github.com/NixOS/nixpkgs/commit/ce9097ba7fe3af8dc6c3c6d941cfd779c9b41ad3)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/27832711861/attempts/1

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
  /nix/store/pbxaxw987vwzar9y2nnnf64fcv59kbzl-amule-daemon-3.0.0 \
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
  /nix/store/iqnfhpwnz0c419xhxqps77g38s6rb3qq-amule-daemon-3.0.0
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

  :x: 2 packages failed to build:

- amule
- amule-gui

  :white_check_mark: 3 packages built:

- amule-cmd
- amule-daemon
- amule-web

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- amule
- amule-gui

  :white_check_mark: 3 packages built:

- amule-cmd
- amule-daemon
- amule-web
