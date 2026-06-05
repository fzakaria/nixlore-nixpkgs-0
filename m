From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Fri, 05 Jun 2026 20:12:24 +0000
Message-ID: <494239.c4635136745@nixpkgs.nixlore.dev>
In-Reply-To: <494239@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#issuecomment-4635136745
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494239`
Commit: `f527b537ce871e660c8345aa08f5558a6b534690`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nanobench
- tt-logger
- tt-umd

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- nanobench
- tt-logger
- tt-umd

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nanobench

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nanobench

---

nanobench
<pre> 1156 | constexpr uint64_t(Rng::min)() {
      |                         ^
      | static
/nix/var/nix/builds/nix-95327-1007143906/source/src/include/nanobench.h:1160:1: error: &#x27;max&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
 1160 | constexpr uint64_t(Rng::max)() {
      | ^
      | LIBC_INLINE
/nix/var/nix/builds/nix-95327-1007143906/source/src/include/nanobench.h:1175:15: error: method &#x27;bounded&#x27; can be made static [readability-convert-member-functions-to-static,-warnings-as-errors]
 1174 | ANKERL_NANOBENCH_NO_SANITIZE(&quot;integer&quot;, &quot;undefined&quot;)
      | static
 1175 | uint32_t Rng::bounded(uint32_t range) noexcept {
      |               ^
/nix/var/nix/builds/nix-95327-1007143906/source/src/include/nanobench.h:1181:1: error: &#x27;uniform01&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
 1181 | double Rng::uniform01() noexcept {
      | ^
      | LIBC_INLINE
/nix/var/nix/builds/nix-95327-1007143906/source/src/include/nanobench.h:1181:13: error: method &#x27;uniform01&#x27; can be made static [readability-convert-member-functions-to-static,-warnings-as-errors]
  585 | double Rng::uniform01() noexcept {
      |             ^
/nix/var/nix/builds/nix-95327-1007143906/source/src/include/nanobench.h:1185:5: error: variable &#x27;d&#x27; of type &#x27;double&#x27; can be</pre>

---

nanobench
<pre>/nix/var/nix/builds/nix-62876-955044821/source/src/include/nanobench.h:574:5: error: &#x27;bounded&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
  574 |     inline uint32_t bounded(uint32_t range) noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-62876-955044821/source/src/include/nanobench.h:585:5: error: &#x27;uniform01&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
  585 |     inline double uniform01() noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-62876-955044821/source/src/include/nanobench.h:606:5: error: &#x27;rotl&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
  606 |     static constexpr uint64_t rotl(uint64_t x, unsigned k) noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-62876-955044821/source/src/include/nanobench.h:1027:2: error: preprocessor condition can be written more concisely using &#x27;#ifdef&#x27; [readability-use-concise-preprocessor-directives,-warnings-as-errors]
 1027 | #if defined(_MSC_VER)
      |  ^~ ~~~~~~~~~~~~~~~~~
      |  ifdef _MSC_VER
/nix/var/nix/builds/nix-62876-955044821/source/src/include/nanobench.h:1046:6: error: preprocessor condition can be written more concisely using &#x27;#ifdef&#x27; [readability-use-concise-preprocessor-directives,-warnings-as-errors]
 1046 | #    if defined(__clang__)
      |      ^~ ~~~~~~~~~~~~~~~~~~
      |      i</pre>
