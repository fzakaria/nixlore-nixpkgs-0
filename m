From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: 1.0.175 -> 1.0.194
Date: Wed, 22 Apr 2026 09:09:07 +0000
Message-ID: <512303.c4294966315@nixpkgs.nixlore.dev>
In-Reply-To: <512303@nixpkgs.nixlore.dev>
References: <512303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512303#issuecomment-4294966315
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512303`
Commit: [`eb53eea2c0429f9363c70b37434e5406b7fa832e`](https://github.com/NixOS/nixpkgs/commit/eb53eea2c0429f9363c70b37434e5406b7fa832e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb53eea2c0429f9363c70b37434e5406b7fa832e..pull/512303/head))
Merge: [`912e88dc5586256ebd7c69214c1ff883c048519b`](https://github.com/NixOS/nixpkgs/commit/912e88dc5586256ebd7c69214c1ff883c048519b)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24769368223

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zcash

  :white_check_mark: 3 packages built:

- cxx-rs
- cxx-rs.dev
- cxx-rs.doc

---

Error logs: `x86_64-linux`

zcash
<pre>checking whether bswap_64 is declared... yes
checking whether __builtin_clz is declared... no
checking whether __builtin_clzl is declared... no
checking whether __builtin_clzll is declared... no
checking for MSG_NOSIGNAL... yes
checking for gmtime_r... yes
checking for visibility attribute... yes
checking for thread_local support... yes
checking for fdatasync... yes
checking for F_FULLFSYNC... no
checking for O_CLOEXEC... yes
checking for __builtin_prefetch... yes
checking for _mm_prefetch... yes
checking for strong getauxval support in the system headers... no
checking for weak getauxval support in the compiler... yes
checking for Berkeley DB C++ headers... default
checking for main in -ldb_cxx-6.2... yes
checking for boostlib &gt;= 1.77 (107700)... yes
checking whether the Boost::System library is available... yes
configure: error: Could not find a version of the Boost::System library!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- zcash

  :white_check_mark: 3 packages built:

- cxx-rs
- cxx-rs.dev
- cxx-rs.doc

---

Error logs: `aarch64-linux`

zcash
<pre>checking whether bswap_64 is declared... yes
checking whether __builtin_clz is declared... no
checking whether __builtin_clzl is declared... no
checking whether __builtin_clzll is declared... no
checking for MSG_NOSIGNAL... yes
checking for gmtime_r... yes
checking for visibility attribute... yes
checking for thread_local support... yes
checking for fdatasync... yes
checking for F_FULLFSYNC... no
checking for O_CLOEXEC... yes
checking for __builtin_prefetch... yes
checking for _mm_prefetch... no
checking for strong getauxval support in the system headers... yes
checking for weak getauxval support in the compiler... yes
checking for Berkeley DB C++ headers... default
checking for main in -ldb_cxx-6.2... yes
checking for boostlib &gt;= 1.77 (107700)... yes
checking whether the Boost::System library is available... yes
configure: error: Could not find a version of the Boost::System library!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zcash

  :white_check_mark: 3 packages built:

- cxx-rs
- cxx-rs.dev
- cxx-rs.doc

---

Error logs: `x86_64-darwin`

zcash
<pre>checking whether bswap_64 is declared... no
checking whether __builtin_clz is declared... no
checking whether __builtin_clzl is declared... no
checking whether __builtin_clzll is declared... no
checking for MSG_NOSIGNAL... yes
checking for gmtime_r... yes
checking for visibility attribute... yes
checking for thread_local support... yes
checking for fdatasync... no
checking for F_FULLFSYNC... yes
checking for O_CLOEXEC... yes
checking for __builtin_prefetch... yes
checking for _mm_prefetch... yes
checking for strong getauxval support in the system headers... no
checking for weak getauxval support in the compiler... yes
checking for Berkeley DB C++ headers... default
checking for main in -ldb_cxx-6.2... yes
checking for boostlib &gt;= 1.77 (107700)... yes
checking whether the Boost::System library is available... yes
configure: error: Could not find a version of the Boost::System library!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- cxx-rs
- cxx-rs.dev
- cxx-rs.doc
