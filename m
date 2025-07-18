From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] pkgsStatic.difftastic: fix build
Date: Fri, 18 Jul 2025 09:24:17 +0000
Message-ID: <426318.c3088769522@nixpkgs.nixlore.dev>
In-Reply-To: <426318@nixpkgs.nixlore.dev>
References: <426318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426318#issuecomment-3088769522
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426318 -p pkgsStatic.difftastic`
Commit: [`fb3005f6a55fba424724e864ea714c63da7b054c`](https://github.com/NixOS/nixpkgs/commit/fb3005f6a55fba424724e864ea714c63da7b054c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb3005f6a55fba424724e864ea714c63da7b054c..pull/426318/head))
Merge: [`3bfeb00437841142e6a4159ad2d058844c03e515`](https://github.com/NixOS/nixpkgs/commit/3bfeb00437841142e6a4159ad2d058844c03e515)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16366832150

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426318-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8rkia8z9041wqgn23vn0s4ii9pzf65xb-difftastic-static-x86_64-unknown-linux-musl-0.64.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426318-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r57n7mp6dqh62pz4mbzpksf5pjgblnrj-difftastic-static-aarch64-unknown-linux-musl-0.64.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.difftastic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.difftastic

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pkgsStatic.difftastic

---

Error logs: `x86_64-darwin`

pkgsStatic.difftastic
<pre>warning: difftastic@0.64.0:   115 | unsigned tree_sitter_r_external_scanner_serialize(void *payload, char *buffer) {
warning: difftastic@0.64.0:       |                                                                        ^
warning: difftastic@0.64.0: vendored_parsers/tree-sitter-r-src/scanner.cc:119:55: warning: unused parameter 'payload' [-Wunused-parameter]
warning: difftastic@0.64.0:   119 | void tree_sitter_r_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
warning: difftastic@0.64.0:       |                                                       ^
warning: difftastic@0.64.0: vendored_parsers/tree-sitter-r-src/scanner.cc:119:76: warning: unused parameter 'buffer' [-Wunused-parameter]
warning: difftastic@0.64.0:   119 | void tree_sitter_r_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
warning: difftastic@0.64.0:       |                                                                            ^
warning: difftastic@0.64.0: vendored_parsers/tree-sitter-r-src/scanner.cc:119:93: warning: unused parameter 'length' [-Wunused-parameter]
warning: difftastic@0.64.0:   119 | void tree_sitter_r_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
warning: difftastic@0.64.0:       |                                                                                             ^
warning: difftastic@0.64.0: 6 warnings generated.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
error: could not compile `difftastic` (bin "difft") due to 1 previous error</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pkgsStatic.difftastic

---

Error logs: `aarch64-darwin`

pkgsStatic.difftastic
<pre>warning: difftastic@0.64.0:   115 | unsigned tree_sitter_r_external_scanner_serialize(void *payload, char *buffer) {
warning: difftastic@0.64.0:       |                                                                        ^
warning: difftastic@0.64.0: vendored_parsers/tree-sitter-r-src/scanner.cc:119:55: warning: unused parameter 'payload' [-Wunused-parameter]
warning: difftastic@0.64.0:   119 | void tree_sitter_r_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
warning: difftastic@0.64.0:       |                                                       ^
warning: difftastic@0.64.0: vendored_parsers/tree-sitter-r-src/scanner.cc:119:76: warning: unused parameter 'buffer' [-Wunused-parameter]
warning: difftastic@0.64.0:   119 | void tree_sitter_r_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
warning: difftastic@0.64.0:       |                                                                            ^
warning: difftastic@0.64.0: vendored_parsers/tree-sitter-r-src/scanner.cc:119:93: warning: unused parameter 'length' [-Wunused-parameter]
warning: difftastic@0.64.0:   119 | void tree_sitter_r_external_scanner_deserialize(void *payload, const char *buffer, unsigned length) {
warning: difftastic@0.64.0:       |                                                                                             ^
warning: difftastic@0.64.0: 6 warnings generated.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: difftastic@0.64.0: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
error: could not compile `difftastic` (bin "difft") due to 1 previous error</pre>
