From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 16.1.0
Date: Sun, 26 Oct 2025 00:12:13 +0000
Message-ID: <455656.c3447884125@nixpkgs.nixlore.dev>
In-Reply-To: <455656@nixpkgs.nixlore.dev>
References: <455656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455656#issuecomment-3447884125
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455656`
Commit: [`5d528a08e7f2e8b2079dfe7f6eb7cf3d4e75c57a`](https://github.com/NixOS/nixpkgs/commit/5d528a08e7f2e8b2079dfe7f6eb7cf3d4e75c57a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d528a08e7f2e8b2079dfe7f6eb7cf3d4e75c57a..pull/455656/head))
Merge: [`8487a84487b9577c910302c08c762dd412f760b0`](https://github.com/NixOS/nixpkgs/commit/8487a84487b9577c910302c08c762dd412f760b0)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18809329483

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi

---

Error logs: `x86_64-linux`

xyce
<pre>checking for uname... yes
checking for amd_valid in -lamd... yes
checking for main in -lteuchoscore... yes
configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
checking for main in -lteuchoscore... (cached) yes
checking for main in -lteuchosremainder... yes
checking for main in -lteuchosnumerics... yes
checking for main in -lteuchoscomm... yes
checking for main in -lteuchosparameterlist... yes
checking for trilinos_klu_defaults in -ltrilinosss... yes
configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
checking for main in -ltriutils... yes
configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
checking for main in -lepetra... yes
configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
checking for main in -lepetraext... yes
checking for g++ -std=gnu++11 options needed to detect all undeclared functions... none needed
checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
checking for Teuchos_SerialDenseMatrix.hpp... no
configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.</pre>

xyce-parallel
<pre>checking for library containing MPI_Bcast... none required
checking for amd_valid in -lamd... yes
checking for main in -lteuchoscore... yes
configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
checking for main in -lteuchoscore... (cached) yes
checking for main in -lteuchosremainder... yes
checking for main in -lteuchosnumerics... yes
checking for main in -lteuchoscomm... yes
checking for main in -lteuchosparameterlist... yes
checking for trilinos_klu_defaults in -ltrilinosss... yes
configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
checking for main in -ltriutils... yes
configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
checking for main in -lepetra... yes
configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
checking for main in -lepetraext... yes
checking for mpicxx -std=gnu++11 options needed to detect all undeclared functions... none needed
checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
checking for Teuchos_SerialDenseMatrix.hpp... no
configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.</pre>

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- trilinos
- trilinos-mpi
