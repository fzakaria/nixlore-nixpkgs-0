From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] play-with-mpv: unstable-2021-04-02 -> 0.1.0
Date: Tue, 24 Nov 2026 06:15:19 +0000
Message-ID: <592151.c7123744489@nixpkgs.nixlore.dev>
In-Reply-To: <592151@nixpkgs.nixlore.dev>
References: <592151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592151#issuecomment-7123744489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592151`
Commit: [`2eae78c2fd22d0ea981ff002dde8c5bf3de58433`](https://github.com/NixOS/nixpkgs/commit/2eae78c2fd22d0ea981ff002dde8c5bf3de58433) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eae78c2fd22d0ea981ff002dde8c5bf3de58433..pull/592151/head))
Merge: [`767c6e80f6a2dba19b82c0fc70e643c7957c2be0`](https://github.com/NixOS/nixpkgs/commit/767c6e80f6a2dba19b82c0fc70e643c7957c2be0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45338083416/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x844l5zd373ssn7x2q08nsmigw9bimvm-play-with-mpv-0.1.0 \
  /nix/store/bn4835bxs41529v8n6vl8f9md89varfd-play-with-mpv-0.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f97fbhg32cnh5m7mc0ngkhsdzf36g8n6-play-with-mpv-0.1.0 \
  /nix/store/4cymipm752j4pi8g83sfdpdhc5yp77b1-play-with-mpv-0.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxaw1ai5y231d8dscgifdnl1vaw2j03f-play-with-mpv-0.1.0-dist \
  /nix/store/kxxgbb40rlr9lhybcijlzhj048lbsyp1-play-with-mpv-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- play-with-mpv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- play-with-mpv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- play-with-mpv
