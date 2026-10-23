From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.17.19 -> 1.19.1
Date: Fri, 23 Oct 2026 02:10:40 +0000
Message-ID: <559641.c6355708905@nixpkgs.nixlore.dev>
In-Reply-To: <559641@nixpkgs.nixlore.dev>
References: <559641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559641#issuecomment-6355708905
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559641`
Commit: [`f0f9f4b63b7a5883c612d216fd4cba44ac74c300`](https://github.com/NixOS/nixpkgs/commit/f0f9f4b63b7a5883c612d216fd4cba44ac74c300) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0f9f4b63b7a5883c612d216fd4cba44ac74c300..pull/559641/head))
Merge: [`667a5b54e99fb9b693c8e4266e6e8af8bfcd7cdd`](https://github.com/NixOS/nixpkgs/commit/667a5b54e99fb9b693c8e4266e6e8af8bfcd7cdd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39887782648/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhw4smvmaj8qa9j52ng0p7lxyqzrdd9l-ibus-table-others-1.3.22 \
  /nix/store/aqyns82v44n7i643aaj6wcfwz8rcz1r5-ibus-table-chinese-1.8.14 \
  /nix/store/35049r70zp6shq8g8j6icasig9r0sl3p-ibus-table-1.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdhfannsyk83vh2sjbvrklgq17swj65s-ibus-table-1.18.0 \
  /nix/store/8r3kps4ckpip7sbsqvasqiibfryl2gqf-ibus-table-others-1.3.22 \
  /nix/store/1ii9mwgr8n4dlk5ggbq6ckvc1glgwnkq-ibus-table-chinese-1.8.14
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ibus-engines.table
- ibus-engines.table-chinese
- ibus-engines.table-others

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ibus-engines.table
- ibus-engines.table-others
- ibus-engines.table-chinese

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
