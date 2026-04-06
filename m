From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Mon, 06 Apr 2026 22:22:29 +0000
Message-ID: <506404.c4195332433@nixpkgs.nixlore.dev>
In-Reply-To: <506404@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#issuecomment-4195332433
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506404`
Commit: [`4aa662182950171f486dbde6666aa14a6c340595`](https://github.com/NixOS/nixpkgs/commit/4aa662182950171f486dbde6666aa14a6c340595) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4aa662182950171f486dbde6666aa14a6c340595..pull/506404/head))
Merge: [`1a39cf04be154f60d7f228ba4b0d65dca520a4a2`](https://github.com/NixOS/nixpkgs/commit/1a39cf04be154f60d7f228ba4b0d65dca520a4a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24053628373

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506404-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nl73mj95x35rg2dsdsrsndr4n480rq1a-asphalt-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506404-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnyxdnqqlix2h263bpxg4bafzjkx4fvp-asphalt-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506404-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gwz65hxxb2fq9bfc85kxxh1hcfsc34j-asphalt-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506404-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/npgbq5qf3xkydk983lmkyr7yhn2gnhdy-asphalt-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asphalt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asphalt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- asphalt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- asphalt
