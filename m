From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-wit: 1.3.0 -> 1.4.0
Date: Thu, 16 Jul 2026 16:48:30 +0000
Message-ID: <542450.c4994422375@nixpkgs.nixlore.dev>
In-Reply-To: <542450@nixpkgs.nixlore.dev>
References: <542450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542450#issuecomment-4994422375
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542450`
Commit: [`700c47a50451a3ab4000954f363a5ccbaf35fb94`](https://github.com/NixOS/nixpkgs/commit/700c47a50451a3ab4000954f363a5ccbaf35fb94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/700c47a50451a3ab4000954f363a5ccbaf35fb94..pull/542450/head))
Merge: [`3021d2a79ac59e03ee403cfcfc47ad6c3c76c3e9`](https://github.com/NixOS/nixpkgs/commit/3021d2a79ac59e03ee403cfcfc47ad6c3c76c3e9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/29515993284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/rb6cayhwc8m0p2709lzg7lk8daw2452p-python3.13-python-tree-sitter-wit-1.4.0-dist \
  /nix/store/wmp41i2k1na0v76zcc5rwycxwj3rmii5-steelix-0-unstable-2026-05-21 \
  /nix/store/7w07grsnp244wvpbrv3v1y2gllrd6c9a-helix-25.07.1 \
  /nix/store/93c46lcm44wmr0l2239rp23f317i4j51-diffsitter-0.8.4 \
  /nix/store/yzh5x8am8asjrwq8zh9f4zka3rjfk7rm-python3.14-python-tree-sitter-wit-1.4.0-dist \
  /nix/store/0yl5x4s07r6ks08yyzcwx201rdgjpxlj-python3.13-python-tree-sitter-wit-1.4.0 \
  /nix/store/yiaf4iqpw3hdfdyl5vdkcnp6wl6msj7k-python3.14-python-tree-sitter-wit-1.4.0 \
  /nix/store/sg2han908fj867gvg1by96hjcdda1jyr-evil-helix-20250915 \
  /nix/store/cffp1wp384yknj4ibj3hmffw06mnmsqn-tree-sitter-wit-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/flk2dih0682vzgq4qz6japla4xcmn4j2-diffsitter-0.8.4 \
  /nix/store/b1y95dwns88cldwy04k0g594vag3cmg0-evil-helix-20250915 \
  /nix/store/f819xnwvqr1rpap1nwrw7a49z5bz18ly-steelix-0-unstable-2026-05-21 \
  /nix/store/i2wazzl49pz2vxay3rzv7m3fvw4dmjhf-python3.13-python-tree-sitter-wit-1.4.0-dist \
  /nix/store/3b1kb06wbg40zf885i8lfw6zkqibm502-helix-25.07.1 \
  /nix/store/w0ssjkmfnk47a8k75kwmg87brid1cp22-python3.13-python-tree-sitter-wit-1.4.0 \
  /nix/store/i3pvcq6zsyvknlk79sv3wfcdckx1mfc1-tree-sitter-wit-1.4.0 \
  /nix/store/50az54w679v44vqcdr74mk1fzimiy321-python3.14-python-tree-sitter-wit-1.4.0 \
  /nix/store/d66nplpvz5vhgvykc9ybzk0w2a0jrbkg-python3.14-python-tree-sitter-wit-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/5mp7fji0wmnhvj2cg984ldjk94z6b9mw-helix-25.07.1 \
  /nix/store/lq3xldrgg8ri3hs58a6w3flm8m6nbb34-steelix-0-unstable-2026-05-21 \
  /nix/store/787cjy46dq8bfy55zwkcl6vywcf9wy06-evil-helix-20250915 \
  /nix/store/nca3a6wvmc3drd66fyfzc1sz2jychzgn-python3.14-python-tree-sitter-wit-1.4.0 \
  /nix/store/8k581jczy4msy1b7z89mz49wah27qbh2-diffsitter-0.8.4 \
  /nix/store/rxgx6jwhqjg27s2ivb2cfki1gdnrlsqw-python3.13-python-tree-sitter-wit-1.4.0-dist \
  /nix/store/zlmhyk7lwpwdz8nw2wi2qmbzbl05vs89-tree-sitter-wit-1.4.0 \
  /nix/store/1xk2mp6zzb413p062a1gyz3wpyz3nhll-python3.13-python-tree-sitter-wit-1.4.0 \
  /nix/store/g95c4fv3sbd8l82x8a80pln6hyyd25dy-python3.14-python-tree-sitter-wit-1.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-wit
- python314Packages.tree-sitter-grammars.tree-sitter-wit
- steelix
- tree-sitter-grammars.tree-sitter-wit

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-wit
- python314Packages.tree-sitter-grammars.tree-sitter-wit
- steelix
- tree-sitter-grammars.tree-sitter-wit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-wit
- python314Packages.tree-sitter-grammars.tree-sitter-wit
- steelix
- tree-sitter-grammars.tree-sitter-wit
