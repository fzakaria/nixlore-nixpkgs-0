From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Wed, 21 Oct 2026 21:55:16 +0000
Message-ID: <556629.c6327411405@nixpkgs.nixlore.dev>
In-Reply-To: <556629@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#issuecomment-6327411405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 556629`
Commit: [`c5941755b471127e4b5bb8a0e73989787aacf8a1`](https://github.com/NixOS/nixpkgs/commit/c5941755b471127e4b5bb8a0e73989787aacf8a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5941755b471127e4b5bb8a0e73989787aacf8a1..pull/556629/head))
Merge: [`433e3dd529e5bcfd5346a350ff2703ee1a5d0c80`](https://github.com/NixOS/nixpkgs/commit/433e3dd529e5bcfd5346a350ff2703ee1a5d0c80)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39680920274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mjxg40j0dkrfqxvdnarbwdrndvqidhyb-kimi-code-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mz5pcsii6ymrlkxvwq6rd75yakyp7k70-kimi-code-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9bs265p9ww7ms87f43y4yna6frzclmr-kimi-code-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kimi-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kimi-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kimi-code
