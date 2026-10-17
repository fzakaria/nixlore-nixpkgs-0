From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 17 Oct 2026 04:02:54 +0000
Message-ID: <531249.c6229400867@nixpkgs.nixlore.dev>
In-Reply-To: <531249@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#issuecomment-6229400867
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d69295d`](https://github.com/Defelo/nixpkgs-review-gha/commit/d69295de7f1cc8031fdd7c2e150f951a9ab37aba))

Command: `nixpkgs-review pr 531249`
Commit: [`f223d4f45032f312b9dc3893e46688f9a8165738`](https://github.com/NixOS/nixpkgs/commit/f223d4f45032f312b9dc3893e46688f9a8165738) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f223d4f45032f312b9dc3893e46688f9a8165738..pull/531249/head))
Merge: [`b350300288b0c897d2a53e86b71ba63f21cf6fd5`](https://github.com/NixOS/nixpkgs/commit/b350300288b0c897d2a53e86b71ba63f21cf6fd5)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39000695263/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/fnqw984rm2icvc6yxdw8nm81xy6ii31n-charles-4.6.8 \
  /nix/store/hb71xwq3pad1cpf9kss0z9hdma4mlbkv-charles-5.2.2 \
  /nix/store/lrvk4q1nrgczyyjw0g30f83hx9w30mly-charles-3.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/il0mq9b0fjvkrq1ijw1rzjrbd56nbins-charles-5.2.2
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

- charles3
- charles4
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
