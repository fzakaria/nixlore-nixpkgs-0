From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.10.10 -> 0.10.11
Date: Tue, 22 Sep 2026 04:49:21 +0000
Message-ID: <565705.c5771363028@nixpkgs.nixlore.dev>
In-Reply-To: <565705@nixpkgs.nixlore.dev>
References: <565705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565705#issuecomment-5771363028
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565705`
Commit: [`e75edde5614216f6c55c0adc5d481c810003cb3a`](https://github.com/NixOS/nixpkgs/commit/e75edde5614216f6c55c0adc5d481c810003cb3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e75edde5614216f6c55c0adc5d481c810003cb3a..pull/565705/head))
Merge: [`633ba149912a98bf356046a47d6c14e0bf2979d4`](https://github.com/NixOS/nixpkgs/commit/633ba149912a98bf356046a47d6c14e0bf2979d4)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/35688023068/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ypgs7k1aj2cga3bs6iq5y3giqlvyyvx6-jjui-0.10.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yyj89ij2wvdxgy4avgab02kxm86zbnqn-jjui-0.10.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xbl9r07fqpcfdlkyxnsyw5yxdwzalz7h-jjui-0.10.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jjui
