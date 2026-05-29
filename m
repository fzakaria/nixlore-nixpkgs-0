From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghr-cli: init at 0.8.1
Date: Fri, 29 May 2026 04:10:43 +0000
Message-ID: <525169.c4570449639@nixpkgs.nixlore.dev>
In-Reply-To: <525169@nixpkgs.nixlore.dev>
References: <525169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525169#issuecomment-4570449639
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525169`
Commit: [`0e787ce25f1f2ef109b95275a0c324bc1ff0bdb5`](https://github.com/NixOS/nixpkgs/commit/0e787ce25f1f2ef109b95275a0c324bc1ff0bdb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e787ce25f1f2ef109b95275a0c324bc1ff0bdb5..pull/525169/head))
Merge: [`22533508576df3e9d5ddaf6a86ad2c89877c7a5b`](https://github.com/NixOS/nixpkgs/commit/22533508576df3e9d5ddaf6a86ad2c89877c7a5b)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/26617226929

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525169-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/jkcsxnmhql6b0fbdz93s3rg909d21iic-ghr-cli-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525169-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/6sg54mnyj4ck0b0ylihxb9rximhw7v16-ghr-cli-0.8.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525169-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/vqpynxkqdwb5icipqc3p4wyxaa2l2ng1-ghr-cli-0.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghr-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghr-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghr-cli
