From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.160.0 -> 1.161.0
Date: Fri, 16 Oct 2026 03:07:06 +0000
Message-ID: <572741.c6207129298@nixpkgs.nixlore.dev>
In-Reply-To: <572741@nixpkgs.nixlore.dev>
References: <572741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572741#issuecomment-6207129298
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`28ac77b`](https://github.com/Defelo/nixpkgs-review-gha/commit/28ac77be9111eeb6fa0da727a611df1d5586cef7))

Command: `nixpkgs-review pr 572741`
Commit: [`c3356452508ca2261a39674efc4db31f10d82eff`](https://github.com/NixOS/nixpkgs/commit/c3356452508ca2261a39674efc4db31f10d82eff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3356452508ca2261a39674efc4db31f10d82eff..pull/572741/head))
Merge: [`7df9d682b05d50b65e8eb1fec65f668b15f4144c`](https://github.com/NixOS/nixpkgs/commit/7df9d682b05d50b65e8eb1fec65f668b15f4144c)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/38833660154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/xacy48v3pwmsn2qjwqlq560mbp32lhf8-circt-1.161.0-lib \
  /nix/store/4pcqfyn8h77djk91psivy50p9562skyn-circt-1.161.0-dev \
  /nix/store/0047ba44psc3vgf51gk0bddblihss8xa-circt-1.161.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/kz7p4rxccxb0rskhj5kysbf07xrdclhl-circt-1.161.0-lib \
  /nix/store/647l37y9hbjfxxms1g3gd0ny3syabqn4-circt-1.161.0-dev \
  /nix/store/7iqs4x07wjwx1vq0csi5q1v1gdsjdf5k-circt-1.161.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/5k215x6a8nv0dw0p3cfji9isi51dga1v-circt-1.161.0-lib \
  /nix/store/yl7d41nzhhbsphn8r6k6flcyjg0kwwqj-circt-1.161.0 \
  /nix/store/f4hjniszrf4bhydfbk482qzr1vjj6a1g-circt-1.161.0-dev
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- circt

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- circt

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- circt
