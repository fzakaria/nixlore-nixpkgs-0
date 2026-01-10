From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.138.0 -> 1.139.0
Date: Sat, 10 Jan 2026 07:41:44 +0000
Message-ID: <478584.c3732110592@nixpkgs.nixlore.dev>
In-Reply-To: <478584@nixpkgs.nixlore.dev>
References: <478584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478584#issuecomment-3732110592
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478584`
Commit: [`f8e53979436a0a8e1733de90adbdbfd91b0a080d`](https://github.com/NixOS/nixpkgs/commit/f8e53979436a0a8e1733de90adbdbfd91b0a080d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8e53979436a0a8e1733de90adbdbfd91b0a080d..pull/478584/head))
Merge: [`7220f0d6a6ae3d386176240342b0f6ce654b0e17`](https://github.com/NixOS/nixpkgs/commit/7220f0d6a6ae3d386176240342b0f6ce654b0e17)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/20871546695

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478584-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/rx041825qy8jqszjsr1m6hsgj3yiqs9s-circt-1.139.0 \
  /nix/store/aqh0nlanzsf3yb0222a119q2jqlll89z-circt-1.139.0-dev \
  /nix/store/5h40vmnj7zyp4jsgipdmglz4gqahrn48-circt-1.139.0-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478584-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/anh46vmyk9xcn9gp04aifb7ipvkawqx8-circt-1.139.0 \
  /nix/store/yj7p24pw46q531wl6gr78c0nbxvb1abp-circt-1.139.0-dev \
  /nix/store/qv7jrz0fb02anfv3pfcbhzfwarc9vglr-circt-1.139.0-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478584-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478584-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- circt
- circt.dev
- circt.lib

---

Error logs: `x86_64-darwin`

circt
<pre>patching script interpreter paths in /nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0
stripping (with command strip and flags -S) in  /nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin
checking for references to /nix/build/nix-4065-4075062172/ in /nix/store/v41261b7q9cz4wmvgf9ndm1akdmlppqz-circt-1.139.0-lib...
patching script interpreter paths in /nix/store/v41261b7q9cz4wmvgf9ndm1akdmlppqz-circt-1.139.0-lib
stripping (with command strip and flags -S) in  /nix/store/v41261b7q9cz4wmvgf9ndm1akdmlppqz-circt-1.139.0-lib/lib
checking for references to /nix/build/nix-4065-4075062172/ in /nix/store/2yxv9avrlwgmww2zjh1186d4z16j1mfl-circt-1.139.0-dev...
patching script interpreter paths in /nix/store/2yxv9avrlwgmww2zjh1186d4z16j1mfl-circt-1.139.0-dev
stripping (with command strip and flags -S) in  /nix/store/2yxv9avrlwgmww2zjh1186d4z16j1mfl-circt-1.139.0-dev/lib
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/arcilator: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-as: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-bmc: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-dis: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-lec: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-lsp-server: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-opt: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-reduce: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-synth: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-test: fixing dylib references
/nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-test-runner-circt-bmc.py: fixing dylib references
error: install_name_tool: input file: /nix/store/7spm656xgasgmaf47v9nqwfmzdwirwci-circt-1.139.0/bin/circt-test-runner-circt-bmc.py is not a Mach-O file</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- circt
- circt.dev
- circt.lib

---

Error logs: `aarch64-darwin`

circt
<pre>patching script interpreter paths in /nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0
stripping (with command strip and flags -S) in  /nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin
checking for references to /nix/build/nix-7353-611247453/ in /nix/store/wx6xcs13s5j6apfsxvkxghddj38ndb4v-circt-1.139.0-lib...
patching script interpreter paths in /nix/store/wx6xcs13s5j6apfsxvkxghddj38ndb4v-circt-1.139.0-lib
stripping (with command strip and flags -S) in  /nix/store/wx6xcs13s5j6apfsxvkxghddj38ndb4v-circt-1.139.0-lib/lib
checking for references to /nix/build/nix-7353-611247453/ in /nix/store/zrl53vg13rjy5w2m6mvi06qz03kk3m44-circt-1.139.0-dev...
patching script interpreter paths in /nix/store/zrl53vg13rjy5w2m6mvi06qz03kk3m44-circt-1.139.0-dev
stripping (with command strip and flags -S) in  /nix/store/zrl53vg13rjy5w2m6mvi06qz03kk3m44-circt-1.139.0-dev/lib
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/arcilator: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-as: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-bmc: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-dis: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-lec: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-lsp-server: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-opt: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-reduce: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-synth: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-test: fixing dylib references
/nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-test-runner-circt-bmc.py: fixing dylib references
error: install_name_tool: input file: /nix/store/k2dimhrbkv6wbdbgf8vckay192sgxjn6-circt-1.139.0/bin/circt-test-runner-circt-bmc.py is not a Mach-O file</pre>
