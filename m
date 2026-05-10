From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph, gephgui-wry: support aarch64 and darwin
Date: Sun, 10 May 2026 15:00:13 +0000
Message-ID: <518718.c4415591267@nixpkgs.nixlore.dev>
In-Reply-To: <518718@nixpkgs.nixlore.dev>
References: <518718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518718#issuecomment-4415591267
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518718`
Commit: [`e3d109c4c4192554f27fe81624152907dbfbe413`](https://github.com/NixOS/nixpkgs/commit/e3d109c4c4192554f27fe81624152907dbfbe413) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3d109c4c4192554f27fe81624152907dbfbe413..pull/518718/head))
Merge: [`b2d97b7e42fc84e120a7df3f1b318286d52d0d8f`](https://github.com/NixOS/nixpkgs/commit/b2d97b7e42fc84e120a7df3f1b318286d52d0d8f)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/25631787172

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518718-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/7xnfa62kw80nwl9pj0vws8l5j997iard-geph5-0.2.102 \
  /nix/store/3hjbjs4zicpir7b8hwww5q02dbnqfdrl-gephgui-wry-5.7.0 \
  /nix/store/f312aga5j4mmpfrfh96n4acmzkxj6rsv-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518718-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/x557vqhpa2rh6jnzwvyb5x39fmwkziap-geph5-0.2.102 \
  /nix/store/rz9i685dy644xbsmmx34qzwmyw5s0qzv-gephgui-wry-5.7.0 \
  /nix/store/3v8sjdvr78lijj8sxy5k3s4h8b1wgfi5-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518718-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/6jkrrz8mf1hvwkyl0apjvgsg301qq8k0-geph5-0.2.102 \
  /nix/store/2wvlmxi7dcmy3b2jvgdz4hfckal352vn-gephgui-wry-5.7.0 \
  /nix/store/ffmlv8n2gsxnpqqx8pq9sxxxcbiwc15r-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518718-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/wav0h70cx33z4hgkvqg8wyyxyz5a995w-geph5-0.2.102 \
  /nix/store/1f2xc00yi9chrinr7pj12g17zhk0npzi-gephgui-wry-5.7.0 \
  /nix/store/8fjabvyws3bg9dr7j5bmqjawkc7843af-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- geph
- gephgui-wry
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- geph
- gephgui-wry
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- geph
- gephgui-wry
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- geph
- gephgui-wry
- tests.config-nix-unit
