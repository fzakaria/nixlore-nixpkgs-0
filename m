From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.8.27 -> 2026.9.24
Date: Mon, 28 Sep 2026 10:15:18 +0000
Message-ID: <560758.c5867935955@nixpkgs.nixlore.dev>
In-Reply-To: <560758@nixpkgs.nixlore.dev>
References: <560758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560758#issuecomment-5867935955
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 560758`
Commit: [`690e4593bd05bebb808fb01c3ee070ab3bc35996`](https://github.com/NixOS/nixpkgs/commit/690e4593bd05bebb808fb01c3ee070ab3bc35996) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/690e4593bd05bebb808fb01c3ee070ab3bc35996..pull/560758/head))
Merge: [`e3ccee342610126e66bd958975953f1cd1954690`](https://github.com/NixOS/nixpkgs/commit/e3ccee342610126e66bd958975953f1cd1954690)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36406890659/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/i178sjabna0a97b2g6zfwf9ikv9zfhsn-evil-helix-20250915 \
  /nix/store/qhrfvm9wmpid82qwbvl3xq7v9q5p4gsv-tree-sitter-sshclientconfig-2026.9.24 \
  /nix/store/4nqsgiix1cl8s5csn9kg4s41hz15w9bs-helix-25.07.1 \
  /nix/store/bagm0mcbhfm2k28n71racqagy1pbhn0l-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/cvbdmpy05kyq99h9j26z8rr3g9r34pcn-tree-sitter-sshclientconfig-2026.9.24 \
  /nix/store/z8siai3al6abysvy9sg05gzw14jf19r0-diffsitter-0.8.4 \
  /nix/store/9j15bdzq5h1xca04xksn5zfrmjwxsfpg-evil-helix-20250915 \
  /nix/store/xncffmm2vdd5bxmmzj6231cff1v907q1-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/qvc3f075xaxdms95ifs1mibjqb1xv5z0-helix-25.07.1 \
  /nix/store/k2jawvm980dxy8vy0k4nzpdxi1f8766s-evil-helix-20250915 \
  /nix/store/awfgr20fpiqmzqxbxazslbj8jmwzsg0y-diffsitter-0.8.4 \
  /nix/store/iyskmkpz3b60752psfwg7x4np4szi1vd-tree-sitter-sshclientconfig-2026.9.24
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

- diffsitter
- tree-sitter-grammars.tree-sitter-sshclientconfig
- evil-helix
- helix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- diffsitter
- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
