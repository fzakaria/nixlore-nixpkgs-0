From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.130 -> 6.4.131
Date: Wed, 06 May 2026 06:32:33 +0000
Message-ID: <517139.c4385647051@nixpkgs.nixlore.dev>
In-Reply-To: <517139@nixpkgs.nixlore.dev>
References: <517139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517139#issuecomment-4385647051
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517139`
Commit: [`9f86a5dba0cda93ee954989a9127f744079cbbbc`](https://github.com/NixOS/nixpkgs/commit/9f86a5dba0cda93ee954989a9127f744079cbbbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f86a5dba0cda93ee954989a9127f744079cbbbc..pull/517139/head))
Merge: [`2a96a0b0f91e0734a6f98c04d6669e41ff78b3a8`](https://github.com/NixOS/nixpkgs/commit/2a96a0b0f91e0734a6f98c04d6669e41ff78b3a8)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25417927982

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517139-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/lm4azxcgplnw1crpw7j54p1rxrcfpvxh-armitage-unstable-2022-12-05 \
  /nix/store/8k715qx26w1k6mrif0q8apqdvrxvh9bd-metasploit-framework-6.4.131 \
  /nix/store/lgxmf81lvd2s5i57x555ykg32vzv0axl-msfpc-1.4.5 \
  /nix/store/i65brxfbp3yqm6j6csg0h4b7h9cmqn3i-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517139-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/pzzhlvmimmkx261hd0ybqw3gk6pxyncg-armitage-unstable-2022-12-05 \
  /nix/store/0cxzsqpi51bfbqhs46jpm5a4flxnaghl-metasploit-framework-6.4.131 \
  /nix/store/xsz5hmnasf8wm6qcvfhn1lql1d4m02ln-msfpc-1.4.5 \
  /nix/store/awxlilkg6jnkm1d2iikvg214vf1n8qyf-social-engineer-toolkit-8.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517139-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ssx358wyb5g5qqh4iilmzxhwxbi2amya-armitage-unstable-2022-12-05 \
  /nix/store/2mvvnr3ng6kb1d1vk2mrvh3dzhr0b8cs-metasploit-framework-6.4.131 \
  /nix/store/0vlgy6raraq2lj1z3cxs14dkqz1irjsh-msfpc-1.4.5 \
  /nix/store/n0vdcma8mfggr5n2jqlx7wwa6lj9hkg3-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517139-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yjy83j5ny2vznma0qrvxa3ahpc8graap-armitage-unstable-2022-12-05 \
  /nix/store/9nj9h14ran2vnh4vpldj8p11iqgs7j3i-metasploit-framework-6.4.131 \
  /nix/store/m1479qzf1cnvi4qplzrr3wrrh1jpwwaa-msfpc-1.4.5 \
  /nix/store/53bi7f0lmgw0dwbbaf26sfy737dz1spc-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
