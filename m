From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-pve-exporter: 3.8.3 -> 3.12.0
Date: Mon, 26 Oct 2026 21:25:53 +0000
Message-ID: <524058.c6427713939@nixpkgs.nixlore.dev>
In-Reply-To: <524058@nixpkgs.nixlore.dev>
References: <524058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524058#issuecomment-6427713939
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524058`
Commit: [`c1f2bb05b24561e7e9c1082a4ae58eebc82e59dc`](https://github.com/NixOS/nixpkgs/commit/c1f2bb05b24561e7e9c1082a4ae58eebc82e59dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1f2bb05b24561e7e9c1082a4ae58eebc82e59dc..pull/524058/head))
Merge: [`024b917efb55cbf0d0f9dfb8bb306d5c567ef2ee`](https://github.com/NixOS/nixpkgs/commit/024b917efb55cbf0d0f9dfb8bb306d5c567ef2ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40403701803/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5p0xadzlnvy40i8dc23apzjc8gxghxv-prometheus_pve_exporter-3.10.2-dist \
  /nix/store/xbxk606pgvablny36kp6azcdawxgchiz-prometheus_pve_exporter-3.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hbr2f8ai5w8f0j2jjw6bdphzl563k8n-prometheus_pve_exporter-3.10.2-dist \
  /nix/store/vyyziksaxw5hb50lgc4j037yqgwcgyks-prometheus_pve_exporter-3.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/phgblm4b4k9iyliv8m12a5sn13qg95aj-prometheus_pve_exporter-3.10.2 \
  /nix/store/qfn4wnafpwh7jjmmn6rsa2qci5qbsdfm-prometheus_pve_exporter-3.10.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-pve-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-pve-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-pve-exporter
