From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduit: 0.9.5 -> 0.9.7
Date: Wed, 06 May 2026 23:13:33 +0000
Message-ID: <511998.c4392887240@nixpkgs.nixlore.dev>
In-Reply-To: <511998@nixpkgs.nixlore.dev>
References: <511998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511998#issuecomment-4392887240
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511998`
Commit: `9b9ed27bc04642f78aef719db1b5d89ebfce9fc0`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- conduit
- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.conduit-mpi.dist
- python313Packages.conduit.dist
- python314Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.conduit-mpi.dist
- python314Packages.conduit.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- conduit
- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.conduit-mpi.dist
- python313Packages.conduit.dist
- python314Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.conduit-mpi.dist
- python314Packages.conduit.dist

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- conduit

  :white_check_mark: 8 packages built:

- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.conduit-mpi.dist
- python313Packages.conduit.dist
- python314Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.conduit-mpi.dist
- python314Packages.conduit.dist

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- conduit

  :white_check_mark: 8 packages built:

- python313Packages.conduit
- python313Packages.conduit-mpi
- python313Packages.conduit-mpi.dist
- python313Packages.conduit.dist
- python314Packages.conduit
- python314Packages.conduit-mpi
- python314Packages.conduit-mpi.dist
- python314Packages.conduit.dist

---

Error logs: `x86_64-darwin`

conduit
<pre>        Start  98: t_conduit_docs_tutorial_move_and_swap
 97/102 Test  #97: t_conduit_docs_tutorial_utils ..............   Passed    0.37 sec
        Start  99: t_conduit_docs_tutorial_errors
 98/102 Test  #98: t_conduit_docs_tutorial_move_and_swap ......   Passed    0.35 sec
        Start 100: t_conduit_docs_relay_io_generic_examples
 99/102 Test  #99: t_conduit_docs_tutorial_errors .............   Passed    0.34 sec
        Start 101: t_conduit_docs_blueprint_examples
100/102 Test #100: t_conduit_docs_relay_io_generic_examples ...   Passed    0.36 sec
        Start 102: t_conduit_docs_blueprint_demos
101/102 Test #101: t_conduit_docs_blueprint_examples ..........   Passed    0.37 sec
102/102 Test #102: t_conduit_docs_blueprint_demos .............   Passed    0.39 sec

99% tests passed, 1 tests failed out of 102

Total Test time (real) =  24.57 sec

The following tests FAILED:
         48 - t_conduit_fixed_size_vector (ILLEGAL)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---

Error logs: `aarch64-darwin`

conduit
<pre>        Start  99: t_conduit_docs_tutorial_errors
 96/102 Test  #96: t_conduit_docs_tutorial_ownership ..........   Passed    0.83 sec
        Start 100: t_conduit_docs_relay_io_generic_examples
 97/102 Test  #97: t_conduit_docs_tutorial_utils ..............   Passed    0.83 sec
        Start 101: t_conduit_docs_blueprint_examples
 98/102 Test  #98: t_conduit_docs_tutorial_move_and_swap ......   Passed    0.82 sec
        Start 102: t_conduit_docs_blueprint_demos
 99/102 Test  #99: t_conduit_docs_tutorial_errors .............   Passed    0.83 sec
100/102 Test #100: t_conduit_docs_relay_io_generic_examples ...   Passed    0.83 sec
101/102 Test #101: t_conduit_docs_blueprint_examples ..........   Passed    0.82 sec
102/102 Test #102: t_conduit_docs_blueprint_demos .............   Passed    0.85 sec

99% tests passed, 1 tests failed out of 102

Total Test time (real) =  24.35 sec

The following tests FAILED:
         48 - t_conduit_fixed_size_vector (SIGTRAP)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
