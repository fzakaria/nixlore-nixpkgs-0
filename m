From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {log4shib,opensaml-cpp,shibboleth-sp,xml-security-c,xml-tooling-c}: migrate source to codeberg, adopt, fix build failure
Date: Mon, 27 Apr 2026 01:20:42 +0000
Message-ID: <513836.c4323595351@nixpkgs.nixlore.dev>
In-Reply-To: <513836@nixpkgs.nixlore.dev>
References: <513836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513836#issuecomment-4323595351
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513836`
Commit: [`04177d7f77a0c1bb5d4dee6626ddc5197b8a3525`](https://github.com/NixOS/nixpkgs/commit/04177d7f77a0c1bb5d4dee6626ddc5197b8a3525) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04177d7f77a0c1bb5d4dee6626ddc5197b8a3525..pull/513836/head))
Merge: [`40b16bc3b8417c5289271d1cc3c9ecd8362d76ef`](https://github.com/NixOS/nixpkgs/commit/40b16bc3b8417c5289271d1cc3c9ecd8362d76ef)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/24971697450

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- opensaml-cpp
- shibboleth-sp

  :white_check_mark: 4 packages built:

- autenticacao-gov-pt-bin
- log4shib
- xml-security-c
- xml-tooling-c

---

Error logs: `x86_64-linux`

opensaml-cpp
<pre>checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for strchr... yes
checking for strdup... yes
checking for strstr... yes
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/bin/grep -E
checking whether gcc is Clang... no
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- opensaml-cpp
- shibboleth-sp

  :white_check_mark: 4 packages built:

- autenticacao-gov-pt-bin
- log4shib
- xml-security-c
- xml-tooling-c

---

Error logs: `aarch64-linux`

opensaml-cpp
<pre>checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for strchr... yes
checking for strdup... yes
checking for strstr... yes
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/g7mn7yzwavbs72dv6mcganlkqjj1bq9w-gnugrep-3.12/bin/grep -E
checking whether gcc is Clang... no
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opensaml-cpp
- shibboleth-sp

  :white_check_mark: 3 packages built:

- log4shib
- xml-security-c
- xml-tooling-c

---

Error logs: `x86_64-darwin`

opensaml-cpp
<pre>checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for strchr... yes
checking for strdup... yes
checking for strstr... yes
checking how to run the C preprocessor... clang -std=gnu23 -std=gnu23 -E
checking for egrep -e... (cached) /nix/store/ggcs7dhvjza0pl1hnwg7h4gjx4brgnm1-gnugrep-3.12/bin/grep -E
checking whether clang -std=gnu23 -std=gnu23 is Clang... yes
checking whether Clang needs flag to prevent &quot;argument unused&quot; warning when linking with -pthread... no
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- opensaml-cpp
- shibboleth-sp

  :white_check_mark: 3 packages built:

- log4shib
- xml-security-c
- xml-tooling-c

---

Error logs: `aarch64-darwin`

opensaml-cpp
<pre>checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking for an ANSI C-conforming const... yes
checking for size_t... yes
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for strchr... yes
checking for strdup... yes
checking for strstr... yes
checking how to run the C preprocessor... clang -std=gnu23 -std=gnu23 -E
checking for egrep -e... (cached) /nix/store/sk1la8r8sa1rlb8m9kwy5hi29f58sjd9-gnugrep-3.12/bin/grep -E
checking whether clang -std=gnu23 -std=gnu23 is Clang... yes
checking whether Clang needs flag to prevent &quot;argument unused&quot; warning when linking with -pthread... no
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>
