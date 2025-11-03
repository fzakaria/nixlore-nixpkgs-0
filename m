From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensaml-cpp: 3.0.1 -> 3.3.1, shibboleth-sp: 3.0.4.1 -> 3.5.1, adopt
Date: Mon, 03 Nov 2025 14:29:10 +0000
Message-ID: <458110.c3480856275@nixpkgs.nixlore.dev>
In-Reply-To: <458110@nixpkgs.nixlore.dev>
References: <458110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458110#issuecomment-3480856275
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458110`
Commit: [`3753871781daaac80ed1c30bb15ce9d67159b051`](https://github.com/NixOS/nixpkgs/commit/3753871781daaac80ed1c30bb15ce9d67159b051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3753871781daaac80ed1c30bb15ce9d67159b051..pull/458110/head))
Merge: [`6bb62ba9333e4ac10855b21acc4c9eea0d95a54e`](https://github.com/NixOS/nixpkgs/commit/6bb62ba9333e4ac10855b21acc4c9eea0d95a54e)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19037477701

---
### `x86_64-linux`

  :x: 1 package failed to build:

- shibboleth-sp

  :white_check_mark: 1 package built:

- opensaml-cpp

---

Error logs: `x86_64-linux`

shibboleth-sp
<pre>checking for getpwnam... yes
checking for getgrnam... yes
checking for initgroups... yes
checking for struct sockaddr_storage... yes
checking for struct sockaddr.sa_len... no
checking for SOCK_CLOEXEC support... yes
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/22r4s6lqhl43jkazn51f3c18qwk894g4-gnugrep-3.12/bin/grep -E
checking whether gcc is Clang... no
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for g++ options needed to detect all undeclared functions... none needed
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... yes
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- shibboleth-sp

  :white_check_mark: 1 package built:

- opensaml-cpp

---

Error logs: `aarch64-linux`

shibboleth-sp
<pre>checking for getpwnam... yes
checking for getgrnam... yes
checking for initgroups... yes
checking for struct sockaddr_storage... yes
checking for struct sockaddr.sa_len... no
checking for SOCK_CLOEXEC support... yes
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/jw3yay18038ibvqip3nxlpdqwfikqsmg-gnugrep-3.12/bin/grep -E
checking whether gcc is Clang... no
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for g++ options needed to detect all undeclared functions... none needed
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... yes
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shibboleth-sp

  :white_check_mark: 1 package built:

- opensaml-cpp

---

Error logs: `x86_64-darwin`

shibboleth-sp
<pre>checking for getpwnam... yes
checking for getgrnam... yes
checking for initgroups... yes
checking for struct sockaddr_storage... yes
checking for struct sockaddr.sa_len... yes
checking for SOCK_CLOEXEC support... no
checking how to run the C preprocessor... clang -E
checking for egrep -e... (cached) /nix/store/fpyld5hhwwk48gpg6fxnflifcs3dsyks-gnugrep-3.12/bin/grep -E
checking whether clang is Clang... yes
checking whether Clang needs flag to prevent &quot;argument unused&quot; warning when linking with -pthread... no
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for clang++ options needed to detect all undeclared functions... none needed
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... no
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shibboleth-sp

  :white_check_mark: 1 package built:

- opensaml-cpp

---

Error logs: `aarch64-darwin`

shibboleth-sp
<pre>checking for getpwnam... yes
checking for getgrnam... yes
checking for initgroups... yes
checking for struct sockaddr_storage... yes
checking for struct sockaddr.sa_len... yes
checking for SOCK_CLOEXEC support... no
checking how to run the C preprocessor... clang -E
checking for egrep -e... (cached) /nix/store/pkm05xssgm2hwdww8d55d7vpfr256j5a-gnugrep-3.12/bin/grep -E
checking whether clang is Clang... yes
checking whether Clang needs flag to prevent &quot;argument unused&quot; warning when linking with -pthread... no
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for clang++ options needed to detect all undeclared functions... none needed
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... no
checking whether the compiler implements namespaces... yes
checking whether the compiler supports Standard Template Library... yes
checking for Boost headers version &gt;= 0.0.0... no
configure: error: cannot find Boost headers version &gt;= 0.0.0</pre>
