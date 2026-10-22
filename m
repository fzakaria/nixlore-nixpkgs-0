From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flufl-bounce: 5.0.1 -> 6.0.0
Date: Thu, 22 Oct 2026 19:41:10 +0000
Message-ID: <572623.c6349677217@nixpkgs.nixlore.dev>
In-Reply-To: <572623@nixpkgs.nixlore.dev>
References: <572623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572623#issuecomment-6349677217
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572623`
Commit: [`65d71124f6af279856e0b084168a81cde8e50c1f`](https://github.com/NixOS/nixpkgs/commit/65d71124f6af279856e0b084168a81cde8e50c1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65d71124f6af279856e0b084168a81cde8e50c1f..pull/572623/head))
Merge: [`fbe172b5d9ef82b4e8f80d783bc43fc7e914a96c`](https://github.com/NixOS/nixpkgs/commit/fbe172b5d9ef82b4e8f80d783bc43fc7e914a96c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39839556716/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14xw1m75a65z7kx98v521ss843560836-python3.14-mailman-3.3.10 \
  /nix/store/dg44qsfjdd9vvkjl5a55950svzcgj6b9-python3.13-flufl-bounce-6.0.0-dist \
  /nix/store/vmczpcpagcn96n62xw7nrak4xrs9j8sm-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/0riyhnwvhsjv1y8gs33zn76amg9d4h2h-python3.13-flufl-bounce-6.0.0 \
  /nix/store/b8i6rcxqa2cv5vrsfs43xdpn12w37swc-python3.14-flufl-bounce-6.0.0 \
  /nix/store/mczy3szanl609w6psq8gc59m6xs5fpin-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/vip9xvsvnnhl1p13clhy22w46xw45f94-python3.14-flufl-bounce-6.0.0-dist \
  /nix/store/bh02gcv49scs2cd852hsy1kqj4g4ahdm-python3.14-mailman-3.3.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3cvpdg016hxlsg9ypwk6d39gszngw84-python3.14-flufl-bounce-6.0.0 \
  /nix/store/38ilbciykjk2ddwyw7dfpy7jjj3x1i7y-python3.14-flufl-bounce-6.0.0-dist \
  /nix/store/pqygp48qa0777394502yigwf6hnr4knw-python3.14-mailman-hyperkitty-1.2.1 \
  /nix/store/vfjqlnfxs2p7yvhan2wwlfk2b7m48wq8-python3.14-mailman-3.3.10-dist \
  /nix/store/wl1csw58m03y4s0swkrjp4yl7lkd7vzv-python3.14-mailman-hyperkitty-1.2.1-dist \
  /nix/store/r7pyp961p124mlpxnzjc39jq2hrgqy0g-python3.13-flufl-bounce-6.0.0-dist \
  /nix/store/dri6q9rd8r56w8qf2x3xarkl0f8chy18-python3.13-flufl-bounce-6.0.0 \
  /nix/store/v68s9ab1a71cp3bg65lysfyw92187gl7-python3.14-mailman-3.3.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/915bf63gdhxk6lknrnlz864ac26y2xb1-python3.13-flufl-bounce-6.0.0 \
  /nix/store/xdhi51mbgpg9mp5gid3lzpdhk9drjwji-python3.14-flufl-bounce-6.0.0-dist \
  /nix/store/pymnwyfqbbgzdl5kmf974j04vpn3159v-python3.14-flufl-bounce-6.0.0 \
  /nix/store/6l405xssxfa1mwgjg71909z0bv77wmbi-python3.13-flufl-bounce-6.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python314Packages.flufl-bounce
- python313Packages.flufl-bounce

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mailman (mailmanPackages.mailman)
- mailman-hyperkitty (mailmanPackages.mailman-hyperkitty)
- python314Packages.flufl-bounce
- python313Packages.flufl-bounce

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.flufl-bounce
- python314Packages.flufl-bounce
