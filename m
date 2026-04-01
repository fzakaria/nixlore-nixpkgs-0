From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjwt: 1.18.1 -> 3.3.2
Date: Wed, 01 Apr 2026 00:04:52 +0000
Message-ID: <505488.c4166482320@nixpkgs.nixlore.dev>
In-Reply-To: <505488@nixpkgs.nixlore.dev>
References: <505488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505488#issuecomment-4166482320
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505488`
Commit: [`397ff2d5ce976642052d388abb7caf907a02154e`](https://github.com/NixOS/nixpkgs/commit/397ff2d5ce976642052d388abb7caf907a02154e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/397ff2d5ce976642052d388abb7caf907a02154e..pull/505488/head))
Merge: [`325edb01f4bc76184cfc6e3596d5f4d2936a1260`](https://github.com/NixOS/nixpkgs/commit/325edb01f4bc76184cfc6e3596d5f4d2936a1260)

Logs: https://github.com/daniel-fahey/nixpkgs-review-gha/actions/runs/23825066800

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- nix-scheduler-hook
- python313Packages.pyslurm
- python313Packages.pyslurm.dist
- python314Packages.pyslurm
- python314Packages.pyslurm.dist
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- slurm.dev
- terminusdb

  :white_check_mark: 1 package built:

- libjwt

---

Error logs: `x86_64-linux`

slurm
<pre>checking for sys/mkdev.h... no
checking for sys/sysmacros.h... yes
checking for program_invocation_name... yes
checking for ptrace64... no
checking for numa_available in -lnuma... yes
checking whether to enable PAM support... yes
checking for pam_get_user in -lpam... yes
checking for misc_conv in -lpam_misc... yes
checking Link to libslurm.so instead of libslurm.o... shared
checking whether sbatch --get-user-env option should load .login... no
checking whether byte ordering is bigendian... no
checking for C99 support... yes
checking whether C compiler accepts -fno-omit-frame-pointer... yes
checking for uid_t and gid_t data sizes)... yes
checking for json installation... /nix/store/z4zgl6wiyydfh9vbwck3i42psg2si311-json-c-0.18-dev
checking for jwt.h... yes
checking for jwt_add_header in -ljwt... no
checking for jwt.h... yes
checking for jwt_add_header in -ljwt... no
configure: error: unable to locate jwt library</pre>

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- nix-scheduler-hook
- python313Packages.pyslurm
- python313Packages.pyslurm.dist
- python314Packages.pyslurm
- python314Packages.pyslurm.dist
- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- slurm.dev
- terminusdb

  :white_check_mark: 1 package built:

- libjwt

---

Error logs: `aarch64-linux`

slurm
<pre>checking for sys/mkdev.h... no
checking for sys/sysmacros.h... yes
checking for program_invocation_name... yes
checking for ptrace64... no
checking for numa_available in -lnuma... yes
checking whether to enable PAM support... yes
checking for pam_get_user in -lpam... yes
checking for misc_conv in -lpam_misc... yes
checking Link to libslurm.so instead of libslurm.o... shared
checking whether sbatch --get-user-env option should load .login... no
checking whether byte ordering is bigendian... no
checking for C99 support... yes
checking whether C compiler accepts -fno-omit-frame-pointer... yes
checking for uid_t and gid_t data sizes)... yes
checking for json installation... /nix/store/053kxc540qiwbjdz72yyaw2m47bdiqbb-json-c-0.18-dev
checking for jwt.h... yes
checking for jwt_add_header in -ljwt... no
checking for jwt.h... yes
checking for jwt_add_header in -ljwt... no
configure: error: unable to locate jwt library</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 1 package built:

- libjwt
