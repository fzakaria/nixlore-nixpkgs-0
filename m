From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrastructure-agent: 1.80.5 -> 2.1.3
Date: Tue, 17 Nov 2026 07:03:16 +0000
Message-ID: <588441.c6941218714@nixpkgs.nixlore.dev>
In-Reply-To: <588441@nixpkgs.nixlore.dev>
References: <588441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588441#issuecomment-6941218714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588441`
Commit: [`ebcec0510699414d509adac22cb05df44d815972`](https://github.com/NixOS/nixpkgs/commit/ebcec0510699414d509adac22cb05df44d815972) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebcec0510699414d509adac22cb05df44d815972..pull/588441/head))
Merge: [`d5332b6aee0d65557617812d350cf9602d1a24ca`](https://github.com/NixOS/nixpkgs/commit/d5332b6aee0d65557617812d350cf9602d1a24ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44017606974/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkmxza1fcz3vcaz58laxa81z02nhnj41-infrastructure-agent-2.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngz5mzwb7m9wwhdn796q5wymlq3xjr78-infrastructure-agent-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/514kqmdhgzgr8k22dbl8ar7js77n6fcn-infrastructure-agent-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- infrastructure-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- infrastructure-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- infrastructure-agent
