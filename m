From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Wed, 18 Mar 2026 08:41:01 +0000
Message-ID: <500725.c4080720956@nixpkgs.nixlore.dev>
In-Reply-To: <500725@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#issuecomment-4080720956
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500725`
Commit: [`164d6bc93a5887ae4121ad72a19a51e60afd33ed`](https://github.com/NixOS/nixpkgs/commit/164d6bc93a5887ae4121ad72a19a51e60afd33ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/164d6bc93a5887ae4121ad72a19a51e60afd33ed..pull/500725/head))
Merge: [`efaf83effdaca98d1d35efe63cfddd091934aa56`](https://github.com/NixOS/nixpkgs/commit/efaf83effdaca98d1d35efe63cfddd091934aa56)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/23229700129

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500725-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/z5kg8i624zl01cw846f160xaymvl51bq-stoolap-0.3.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500725-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/nll9m9r1aypb619210aawkx82i0f5j0y-stoolap-0.3.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500725-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/p6dpv9ziypj2rji3z99smq9mwss89brd-stoolap-0.3.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stoolap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stoolap

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stoolap

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- stoolap

---

Error logs: `aarch64-darwin`

stoolap
<pre>
error: the crate `sha2` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `roaring` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `byteorder` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `bytemuck` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `radsort` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `crc32fast` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `lz4_flex` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: the crate `twox_hash` requires panic strategy `abort` which is incompatible with this crate&#x27;s strategy of `unwind`

error: could not compile `stoolap` (test &quot;delete_test&quot;) due to 62 previous errors
warning: build failed, waiting for other jobs to finish...
error: could not compile `stoolap` (example &quot;product_search&quot;) due to 62 previous errors</pre>
