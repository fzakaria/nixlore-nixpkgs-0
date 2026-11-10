From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 13:50:03 +0000
Message-ID: <581925.c6769057636@nixpkgs.nixlore.dev>
In-Reply-To: <581925@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#issuecomment-6769057636
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 581925`
Commit: [`d721d664b4fea464ed7ab53087158fbb3ef9b200`](https://github.com/NixOS/nixpkgs/commit/d721d664b4fea464ed7ab53087158fbb3ef9b200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d721d664b4fea464ed7ab53087158fbb3ef9b200..pull/581925/head))
Merge: [`b6905b191c584330591434aef141cce1d6d4947b`](https://github.com/NixOS/nixpkgs/commit/b6905b191c584330591434aef141cce1d6d4947b)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42827234104/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6dh7k6k5af8bvi68pjgxk28nm784lj7x-trios-1.7.0-debug \
  /nix/store/zx34rb4c4g8xanckfs6j3rcgksp0cwac-trios-1.7.0-pubcache \
  /nix/store/ll8b4c638d485y71vivywrzx5nrhp99b-trios-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0y8mcd7id7nbqb3kynz6chs5ln3w03ac-trios-1.7.0-pubcache \
  /nix/store/9pg49jj7s7y109b3gm22yr1j1vd9z3kz-trios-1.7.0 \
  /nix/store/avqi0p2bnb8f36j6vl43nwcchpv26rxi-trios-1.7.0-debug
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- trios

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- trios

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
