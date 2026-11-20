From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlabform: 6.3.2 -> 6.3.3
Date: Fri, 20 Nov 2026 20:26:44 +0000
Message-ID: <590964.c7049835569@nixpkgs.nixlore.dev>
In-Reply-To: <590964@nixpkgs.nixlore.dev>
References: <590964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590964#issuecomment-7049835569
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590964`
Commit: [`f7e42ce9a6fef24205901cf87008df4ccee98f60`](https://github.com/NixOS/nixpkgs/commit/f7e42ce9a6fef24205901cf87008df4ccee98f60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7e42ce9a6fef24205901cf87008df4ccee98f60..pull/590964/head))
Merge: [`e80c872addfdc5118c9eb98f429e995eddfcbd97`](https://github.com/NixOS/nixpkgs/commit/e80c872addfdc5118c9eb98f429e995eddfcbd97)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810657741/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg9s9a2fnx4bywbp10ssmxkrq8pfv22q-gitlabform-6.3.3 \
  /nix/store/36mj2an0jmyxh4iyxj756rggv2ghnqwv-gitlabform-6.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2i4izhrk50xribca1nwg7czxrrrb3plj-gitlabform-6.3.3 \
  /nix/store/lx0qxi40ba8bnj8fr9xvasngdczx21bg-gitlabform-6.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc1w409y2svr0wdjr7xspva0nqgv1q66-gitlabform-6.3.3 \
  /nix/store/3c62rccvpp611wcj1lrrx2q45qnj1p4c-gitlabform-6.3.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlabform

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlabform

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlabform
