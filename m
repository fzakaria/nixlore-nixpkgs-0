From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: fix build with gcc15
Date: Fri, 05 Dec 2025 16:53:34 +0000
Message-ID: <468113.c3617705431@nixpkgs.nixlore.dev>
In-Reply-To: <468113@nixpkgs.nixlore.dev>
References: <468113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468113#issuecomment-3617705431
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468113`
Commit: `1f209c802bd2ef0eda75b8bd40a5171f1cebcf99`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- naev

  :white_check_mark: 199 packages built:

- _4ti2
- checkov
- checkov.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- gama
- giac
- giac-with-xcas
- giac.doc
- glpk
- gnudatalanguage
- hal-hardware-analyzer
- haskellPackages.comfort-glpk
- haskellPackages.comfort-glpk.doc
- haskellPackages.glpk-headers
- haskellPackages.glpk-headers.doc
- haskellPackages.hmatrix-glpk
- haskellPackages.hmatrix-glpk.doc
- igraph
- igraph.dev
- igraph.doc
- igraph_0
- igraph_0.dev
- igraph_0.doc
- jasp-desktop
- jupyter-all
- libleidenalg
- minc_widgets
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.control
- python312Packages.control.dist
- python312Packages.cvxopt
- python312Packages.cvxopt.dist
- python312Packages.cvxpy
- python312Packages.cvxpy.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.mim-solvers
- python312Packages.ortools (python312Packages.ortools.python)
- python312Packages.osqp
- python312Packages.osqp.dist
- python312Packages.pepit
- python312Packages.pepit.dist
- python312Packages.picos
- python312Packages.picos.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.qpsolvers
- python312Packages.qpsolvers.dist
- python312Packages.qutip
- python312Packages.qutip.dist
- python312Packages.scikit-survival
- python312Packages.scikit-survival.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.control
- python313Packages.control.dist
- python313Packages.cvxopt
- python313Packages.cvxopt.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.mim-solvers
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.picos
- python313Packages.picos.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- sage
- sageWithDoc
- shogun
- shogun.dev
- shogun.doc
- skytemple
- skytemple.dist
- symphony
- vpv

---

Error logs: `x86_64-linux`

naev
<pre>                                        header_deps + d_generated_deps + fortran_order_deps,
                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                        fortran_inc_args)
                                        ^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py&quot;, line 3123, in generate_single_compile
    commands += self._generate_single_compile_target_args(target, compiler)
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py&quot;, line 3019, in _generate_single_compile_target_args
    commands = self.generate_basic_compiler_args(target, compiler)
  File &quot;/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/backends.py&quot;, line 932, in generate_basic_compiler_args
    commands += compiler.get_option_std_args(target, self.environment, target.subproject)
                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py&quot;, line 517, in get_option_std_args
    assert isinstance(std, str)
           ~~~~~~~~~~^^^^^^^^^^
AssertionError

ERROR: Unhandled python exception

    This is a Meson bug and should be reported!</pre>

---

`naev` fails to build on master
