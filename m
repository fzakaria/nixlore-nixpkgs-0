From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sun, 18 Oct 2026 06:21:13 +0000
Message-ID: <531249.c6246506947@nixpkgs.nixlore.dev>
In-Reply-To: <531249@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#issuecomment-6246506947
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 531249`
Commit: [`de3bb86e35ae9245de279fd59ed888fb7eaec773`](https://github.com/NixOS/nixpkgs/commit/de3bb86e35ae9245de279fd59ed888fb7eaec773) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de3bb86e35ae9245de279fd59ed888fb7eaec773..pull/531249/head))
Merge: [`2f5748658b688c4e14ebc9c759ebcead995db927`](https://github.com/NixOS/nixpkgs/commit/2f5748658b688c4e14ebc9c759ebcead995db927)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39103360015/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/66448fj74ik5b9b4fhn5mfrbpq4vkpdw-charles-4.6.8 \
  /nix/store/8yqccm8y02dkiyqk1d7k8qqaqa4sl39x-charles-5.2.2 \
  /nix/store/zcjc2m4rmvpjjzaf91l9zcki0xssrbxy-charles-3.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/05njyl7qhzhs95yq924zc46h85qnlkn7-charles-5.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/0nacr97mqg91m9dkw7f2xrdwrm8n2r90-charles-5.2.2 \
  /nix/store/mdvpr2fxhcyrian8n7wj1frdqfl7pd6p-charles-4.6.8 \
  /nix/store/7yyv3pysb2m00hgphb1dhk1vhr2131pb-charles-3.12.3
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- charles4
- charles3
- charles (charles5)

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- charles3
- charles4
:white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- charles (charles5)
- charles3
- charles4
