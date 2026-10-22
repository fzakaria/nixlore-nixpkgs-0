From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airgorah: 0.8.1 -> 0.9.0
Date: Thu, 22 Oct 2026 00:38:41 +0000
Message-ID: <567298.c6329805826@nixpkgs.nixlore.dev>
In-Reply-To: <567298@nixpkgs.nixlore.dev>
References: <567298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567298#issuecomment-6329805826
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567298`
Commit: [`3ca62afedd83a58c1424b47226f93c29c2bd25b4`](https://github.com/NixOS/nixpkgs/commit/3ca62afedd83a58c1424b47226f93c29c2bd25b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ca62afedd83a58c1424b47226f93c29c2bd25b4..pull/567298/head))
Merge: [`aefd4dd5849e8330f0a9c154865f6635b34d7c60`](https://github.com/NixOS/nixpkgs/commit/aefd4dd5849e8330f0a9c154865f6635b34d7c60)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39700022895/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nldyaq9vqjz3g7fbb5402c52y23npr5-airgorah-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rml20wg6gxnyfrwa6zrjz313pn60kj0-airgorah-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- airgorah

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- airgorah

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
