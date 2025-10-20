From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: fix build with cmake4
Date: Mon, 20 Oct 2025 10:49:16 +0000
Message-ID: <453814.c3421559998@nixpkgs.nixlore.dev>
In-Reply-To: <453814@nixpkgs.nixlore.dev>
References: <453814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453814#issuecomment-3421559998
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453814`
Commit: [`e514370f735fd01076384f90cc28c43c29c90c0b`](https://github.com/NixOS/nixpkgs/commit/e514370f735fd01076384f90cc28c43c29c90c0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e514370f735fd01076384f90cc28c43c29c90c0b..pull/453814/head))
Merge: [`44b61b4a304bf3d7f61e3d1e4eb03f7e5a6fdcff`](https://github.com/NixOS/nixpkgs/commit/44b61b4a304bf3d7f61e3d1e4eb03f7e5a6fdcff)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18649492962

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ursadb

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ursadb

---

Error logs: `aarch64-linux`

ursadb
<pre>                 from /build/source/libursa/Daemon.cpp:1:
/build/source/libursa/SortedRun.h:1:10: fatal error: emmintrin.h: No such file or directory
    1 | #include &lt;emmintrin.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
make[2]: *** [libursa/CMakeFiles/ursa.dir/build.make:107: libursa/CMakeFiles/ursa.dir/Daemon.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/libursa/QueryResult.h:9,
                 from /build/source/libursa/OnDiskIndex.h:9,
                 from /build/source/libursa/OnDiskDataset.h:12,
                 from /build/source/libursa/DatabaseSnapshot.h:11,
                 from /build/source/libursa/Database.h:10,
                 from /build/source/libursa/Database.cpp:1:
/build/source/libursa/SortedRun.h:1:10: fatal error: emmintrin.h: No such file or directory
    1 | #include &lt;emmintrin.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
make[2]: *** [libursa/CMakeFiles/ursa.dir/build.make:121: libursa/CMakeFiles/ursa.dir/Database.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1095: libursa/CMakeFiles/ursa.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
