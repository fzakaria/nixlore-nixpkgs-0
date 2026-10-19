From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.10.8 -> 2026.10.15
Date: Mon, 19 Oct 2026 17:59:34 +0000
Message-ID: <575958.c6273766960@nixpkgs.nixlore.dev>
In-Reply-To: <575958@nixpkgs.nixlore.dev>
References: <575958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575958#issuecomment-6273766960
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575958`
Commit: [`3397f033b7a3aedd6d6f7cbeaffeade713045432`](https://github.com/NixOS/nixpkgs/commit/3397f033b7a3aedd6d6f7cbeaffeade713045432) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3397f033b7a3aedd6d6f7cbeaffeade713045432..pull/575958/head))
Merge: [`a3b72784fba0acecd3f1b3d049e90a2aa136f6e7`](https://github.com/NixOS/nixpkgs/commit/a3b72784fba0acecd3f1b3d049e90a2aa136f6e7)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/39296061295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/fs1vzpl0hwaw41bwr7kal0b3qkl3jd62-evil-helix-20250915 \
  /nix/store/awmi2sdgv0wnmxg8q3gvh1hcw4lqjhlj-tree-sitter-sshclientconfig-2026.10.15 \
  /nix/store/inmc535alqhdh1g85q0v62g8sv3yg6ri-helix-25.07.1 \
  /nix/store/0ydh7732hv3r3jc9lxjx5733yiln72nq-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/2r3l3lgb9sq774hxv0qidbi5v0rg9nml-tree-sitter-sshclientconfig-2026.10.15 \
  /nix/store/v9ss8gx3n1fjzpbh1f1l4x5vaf58kadz-diffsitter-0.8.4 \
  /nix/store/qb5sv30b1svxp5dbymfzh4jhsr8nrrkz-evil-helix-20250915 \
  /nix/store/6yp9g2r8gqn6vhmh8gkxw4kmxk85pcv9-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/vw1r48whg1m9y1ps9mgpxnanf6zs3hyb-helix-25.07.1 \
  /nix/store/4akh5m3djhbn76772grp3x1d7g62fw2v-evil-helix-20250915 \
  /nix/store/gn3c2rpxnicndrsnw2wlqy305wpfyknj-diffsitter-0.8.4 \
  /nix/store/zvn9pr1kn912hjg3k5h40v25qfwi7wyv-tree-sitter-sshclientconfig-2026.10.15
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- evil-helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- helix
- diffsitter

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- evil-helix
- diffsitter

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- diffsitter
- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
