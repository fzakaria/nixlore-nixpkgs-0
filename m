From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Thu, 03 Dec 2026 07:48:42 +0000
Message-ID: <589441.c7371457594@nixpkgs.nixlore.dev>
In-Reply-To: <589441@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#issuecomment-7371457594
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 589441`
Commit: [`bc6df77af83ae04faa44ae91ef0f0683dfae78c4`](https://github.com/NixOS/nixpkgs/commit/bc6df77af83ae04faa44ae91ef0f0683dfae78c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc6df77af83ae04faa44ae91ef0f0683dfae78c4..pull/589441/head))
Merge: [`3421b6e0d03350dc6ace0986a193c627615fc118`](https://github.com/NixOS/nixpkgs/commit/3421b6e0d03350dc6ace0986a193c627615fc118)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/47060568276/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/2ifyy7iqlrm1vkab8w1n3ljlpcndpk60-antigravity-ide-2.9.0 \
  /nix/store/50qcdmms1q68csbcs3acpfpbnniw1bym-antigravity-ide-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/zpq8r3mgqzskm6hr8dkbwzz5rhyfbdxs-antigravity-ide-2.9.0 \
  /nix/store/1134ndaa4p8ag7lzjrdvsj64fccj19vn-antigravity-ide-2.9.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- antigravity-ide
- antigravity-ide-fhs

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- antigravity-ide
- antigravity-ide-fhs
