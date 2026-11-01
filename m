From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.10.15 -> 2026.10.29
Date: Sun, 01 Nov 2026 13:55:07 +0000
Message-ID: <581714.c6558894541@nixpkgs.nixlore.dev>
In-Reply-To: <581714@nixpkgs.nixlore.dev>
References: <581714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581714#issuecomment-6558894541
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581714`
Commit: [`74eda19b9aafcca99d391de6e0116663a2b6be90`](https://github.com/NixOS/nixpkgs/commit/74eda19b9aafcca99d391de6e0116663a2b6be90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74eda19b9aafcca99d391de6e0116663a2b6be90..pull/581714/head))
Merge: [`8f3cd547614880975e638f1a14ab70683e66e3cf`](https://github.com/NixOS/nixpkgs/commit/8f3cd547614880975e638f1a14ab70683e66e3cf)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/41312519647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/1nc2y094mdd6z9c4bgm766jwmxsf3mzd-helix-25.07.1 \
  /nix/store/dv816xkh8q38yhxxji30mhay97zdvz4j-evil-helix-20250915 \
  /nix/store/zmbjgkcfk7qhckz940v3ldrqdfzv3p2r-diffsitter-0.8.4 \
  /nix/store/babqma6d2gkrhlsj53cmrcv8hyx2mlp5-tree-sitter-sshclientconfig-2026.10.29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/8785zzm36mpv56gidh60khxp4j8nnq8k-evil-helix-20250915 \
  /nix/store/gil1ikzwjhz7wll7jxzkzqg39fjrfgbs-helix-25.07.1 \
  /nix/store/nh1ajdib0ckrklq3k5c327fpyng4vigi-tree-sitter-sshclientconfig-2026.10.29 \
  /nix/store/40q5yh7s0zz6w6r9g6knm05xdw3wwhxy-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/gl69aspfjpzn7sm0j3caqwwp4mqxkhk2-helix-25.07.1 \
  /nix/store/7g3k2p1bidgsqpp7pf1lkf1xgpa57wsy-evil-helix-20250915 \
  /nix/store/n69rpx5afhfxkz3lnf8bfv1kqpbn44iz-diffsitter-0.8.4 \
  /nix/store/5rkgkb1nd5qm0pla3gvh17lym53m33nk-tree-sitter-sshclientconfig-2026.10.29
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- evil-helix
- diffsitter

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- evil-helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- diffsitter
- helix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- diffsitter
- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
