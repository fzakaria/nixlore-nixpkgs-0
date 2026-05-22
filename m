From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Fri, 22 May 2026 10:30:19 +0000
Message-ID: <522703.c4517886161@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4517886161
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522703 -p tests.pnpm -p autobrr -p bash-language-server -p n8n`
Commit: [`4c84d0a0beeb50076f8d9df5e0bf08db36f620c8`](https://github.com/NixOS/nixpkgs/commit/4c84d0a0beeb50076f8d9df5e0bf08db36f620c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c84d0a0beeb50076f8d9df5e0bf08db36f620c8..pull/522703/head))
Merge: [`3d34884e4500005d4baadf082502a0b881b4fcd9`](https://github.com/NixOS/nixpkgs/commit/3d34884e4500005d4baadf082502a0b881b4fcd9)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/26281290784

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522703-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/r4r72c20zv0fmygcqabr5if3x1akm65s-autobrr-1.79.0 \
  /nix/store/mxcirchv78xyig663rvx77rlvfnm2hqd-bash-language-server-5.6.0 \
  /nix/store/b76l1gsc9shfcydgsysggjvqcjjxasf6-n8n-2.20.6 \
  /nix/store/cx8h4fqxrc8hv0ay4wdxd98p3q5car7x-pnpm-empty-lockfile \
  /nix/store/8cqa215w6rx9z99yllr64l0y22fxsp48-pnpm-fixup-state-db-test-salted-8fq27c16qh21 \
  /nix/store/9zfbybj8wjj6dggd1ia0x7ja56j2pxfs-pnpm-test-11.1.2 \
  /nix/store/rig133jkg2b9ng9mn2lp18f19ab23lhl-pnpm-test-11.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522703-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/zw29sg47hlj4wd6hni75sya447ndmx25-autobrr-1.79.0 \
  /nix/store/p4ir59zxj3qc4i14l1px0j3fwgh2as7n-bash-language-server-5.6.0 \
  /nix/store/bys8hrcr2i79nf55a4bmhasad1fldxnx-n8n-2.20.6 \
  /nix/store/gbn3w8jw9ada7h0a2x8ygf2qm4w1r19m-pnpm-empty-lockfile \
  /nix/store/a6xnmnl13wal70i17mdp5qd9z6ds02fn-pnpm-fixup-state-db-test-salted-74ay2yl0a0za \
  /nix/store/4a4cvv9rl2p9fm7hs4i2dxcq50r05jqx-pnpm-test-11.1.2 \
  /nix/store/856fy8zyymfi655m9hhh0i835lp3i1vc-pnpm-test-11.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522703-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/68b3g07ybxss7fn2jjb0wwjcq97flrh1-bash-language-server-5.6.0 \
  /nix/store/isvym25v5zcyk2wrai592g5d2h16wcyj-pnpm-test-11.1.2 \
  /nix/store/80v5ykfcpw1hw3m99ynqhbmz309pa4ll-pnpm-test-11.1.2 \
  /nix/store/w09ka9xmnabw8z9lr40l0dafh4p8mhrf-pnpm-empty-lockfile \
  /nix/store/qjy47r97ih84w1anr0kqqc98mv74w961-pnpm-fixup-state-db-test-salted-c3hcp2pc1i75
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522703-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/8jmj36b0pil26disvsk1r71ly872bhlg-autobrr-1.79.0 \
  /nix/store/pbba99rn8ldxvf8vq68q7b8m7s1pf90n-bash-language-server-5.6.0 \
  /nix/store/jp400l9flciqngnw88ii5i7ax5jp2qq1-pnpm-test-11.1.2 \
  /nix/store/wvy49fv7nif51hl36hw6xx6saa966yj8-pnpm-test-11.1.2 \
  /nix/store/gvdc3q34s2lwn56xp3zg27mkhbb1yx2g-pnpm-empty-lockfile \
  /nix/store/hdv05k7nm5082l15yimy50ikpy74y1ly-pnpm-fixup-state-db-test-salted-qvbpl7sfw0yn
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- autobrr
- bash-language-server
- n8n
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- autobrr
- bash-language-server
- n8n
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- autobrr
- n8n

  :white_check_mark: 5 packages built:

- bash-language-server
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

---

Error logs: `x86_64-darwin`

n8n
<pre>@n8n/design-system:build: Error: getaddrinfo ENOTFOUND localhost
@n8n/design-system:build:     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
@n8n/design-system:build:   errno: -3008,
@n8n/design-system:build:   code: &#x27;ENOTFOUND&#x27;,
@n8n/design-system:build:   syscall: &#x27;getaddrinfo&#x27;,
@n8n/design-system:build:   hostname: &#x27;localhost&#x27;
@n8n/design-system:build: }
@n8n/design-system:build:  ELIFECYCLE  Command failed with exit code 1.
n8n-workflow:build:  ELIFECYCLE  Command failed.
 ERROR  @n8n/design-system#build: command (/nix/build/nix-27571-78223883/source/packages/frontend/@n8n/design-system) /nix/store/1gd9q2hpcbdy58n21r8h1k6rzprpwcqb-pnpm-10.33.4/bin/pnpm run build exited (1)

 Tasks:    20 successful, 22 total
Cached:    0 cached, 22 total
  Time:    1m6.313s
Failed:    @n8n/design-system#build

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
 ELIFECYCLE  Command failed with exit code 1.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- n8n

  :white_check_mark: 6 packages built:

- autobrr
- bash-language-server
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

---

Error logs: `aarch64-darwin`

n8n
<pre>@n8n/design-system:build: Error: getaddrinfo ENOTFOUND localhost
@n8n/design-system:build:     at GetAddrInfoReqWrap.onlookup [as oncomplete] (node:internal/dns/promises:88:17) {
@n8n/design-system:build:   errno: -3008,
@n8n/design-system:build:   code: &#x27;ENOTFOUND&#x27;,
@n8n/design-system:build:   syscall: &#x27;getaddrinfo&#x27;,
@n8n/design-system:build:   hostname: &#x27;localhost&#x27;
@n8n/design-system:build: }
@n8n/design-system:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/expression-runtime:build:  ELIFECYCLE  Command failed.
 ERROR  @n8n/design-system#build: command (/nix/build/nix-49284-1304224823/source/packages/frontend/@n8n/design-system) /nix/store/3ygfga6470hpqzxkid2jnh50ikzr4b26-pnpm-10.33.4/bin/pnpm run build exited (1)

 Tasks:    19 successful, 21 total
Cached:    0 cached, 21 total
  Time:    31.068s
Failed:    @n8n/design-system#build

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
 ELIFECYCLE  Command failed with exit code 1.</pre>
