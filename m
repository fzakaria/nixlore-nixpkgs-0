From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] treewide: move NIX_LDFLAGS into env for structuredAttrs (l-o)
Date: Sun, 08 Feb 2026 09:42:32 +0000
Message-ID: <486055.c3866769189@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055#issuecomment-3866769189
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486055`
Commit: `056ccdfcf4ec3947e7d43740a5b61864f6cfbccf`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- nexuiz
- skypilot
- skypilot.dist

  :white_check_mark: 118 packages built:

- abcde
- aligator
- aligator.doc
- bonmin
- casadi
- cbc
- cgl
- clp
- crocoddyl
- crocoddyl.doc
- cyanrip
- fast-downward
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- haskellPackages.coinor-clp
- haskellPackages.coinor-clp.doc
- isrcsubmit
- isrcsubmit.dist
- kdePackages.audex
- kdePackages.audex.debug
- kdePackages.audex.dev
- kdePackages.audex.devtools
- kdePackages.audiocd-kio
- kdePackages.audiocd-kio.debug
- kdePackages.audiocd-kio.dev
- kdePackages.audiocd-kio.devtools
- kdePackages.k3b
- kdePackages.k3b.debug
- kdePackages.k3b.dev
- kdePackages.k3b.devtools
- kdePackages.libkcddb
- kdePackages.libkcddb.debug
- kdePackages.libkcddb.dev
- kdePackages.libkcddb.devtools
- libdiscid
- libmusicbrainz
- librelane
- librelane.dist
- mim-solvers
- minizinc
- minizinc-ide
- ndcurves
- ndcurves.doc
- nemo-preview
- nnn
- openmvg
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- osi
- perlPackages.MusicBrainzDiscID (perl5Packages.MusicBrainzDiscID)
- perlPackages.MusicBrainzDiscID.devdoc (perl5Packages.MusicBrainzDiscID.devdoc)
- picard
- picard.dist
- pinocchio
- pinocchio.doc
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.discid
- python313Packages.discid.dist
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.pulp
- python313Packages.pulp.dist
- python313Packages.pyschedule
- python313Packages.pyschedule.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.tsid
- python313Packages.tsid.doc
- python314Packages.aerosandbox
- python314Packages.aerosandbox.dist
- python314Packages.aligator
- python314Packages.aligator.doc
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.crocoddyl.doc
- python314Packages.discid
- python314Packages.discid.dist
- python314Packages.example-robot-data
- python314Packages.example-robot-data.doc
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.ndcurves.doc
- python314Packages.neuralfoil
- python314Packages.neuralfoil.dist
- python314Packages.pinocchio
- python314Packages.pinocchio.doc
- python314Packages.pulp
- python314Packages.pulp.dist
- python314Packages.pyschedule
- python314Packages.pyschedule.dist
- python314Packages.tsid
- python314Packages.tsid.doc
- sound-juicer
- symphony
- tellico
- tsid
- tsid.doc
- whipper
- whipper.dist
- whipper.man

---

Error logs: `x86_64-linux`

nexuiz
<pre>make[1]: Entering directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;

========== darkplaces-glx (release) ==========
make darkplaces-glx \
	DP_MAKE_TARGET=linux DP_SOUND_API=ALSA \
	CFLAGS=&quot;-MMD  -DDP_FS_BASEDIR=&#x27;\&quot;/nix/store/p1km8rv25k7diq3vydk05j0b88w50wkg-nexuiz-2.5.2/share/nexuiz\&quot;&#x27; -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement   -O2 -fno-strict-aliasing &quot;\
	LDFLAGS=&quot;-O2 -fno-strict-aliasing  -DSVNREVISION=`test -d .svn &amp;&amp; svnversion || echo -` -DBUILDTYPE=release -lm -lrt -ldl -L/usr/X11R6/lib64 -lX11 -lXpm -lXext -lXxf86dga -lXxf86vm -lasound &quot; LEVEL=2
make[2]: Entering directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
gcc -MMD  -DDP_FS_BASEDIR=&#x27;&quot;/nix/store/p1km8rv25k7diq3vydk05j0b88w50wkg-nexuiz-2.5.2/share/nexuiz&quot;&#x27; -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement   -O2 -fno-strict-aliasing  -c sys_linux.c -o sys_linux.o
In file included from quakedef.h:49,
                 from sys_linux.c:1:
qtypes.h:9:26: error: cannot use keyword &#x27;false&#x27; as enumeration constant
    9 | typedef enum qboolean_e {false, true} qboolean;
      |                          ^~~~~
qtypes.h:9:26: note: &#x27;false&#x27; is a keyword with &#x27;-std=c23&#x27; onwards
make[2]: *** [makefile.inc:501: sys_linux.o] Error 1
make[2]: Leaving directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
make[1]: *** [makefile.inc:446: bin-release] Error 2
make[1]: Leaving directory &#x27;/build/Nexuiz/sources/darkplaces&#x27;
make: *** [makefile.inc:360: cl-release] Error 2</pre>

skypilot
<pre>adding &#x27;sky/utils/kubernetes/gpu_labeler.py&#x27;
adding &#x27;sky/utils/kubernetes/k8s_gpu_labeler_job.yaml&#x27;
adding &#x27;sky/utils/kubernetes/k8s_gpu_labeler_setup.yaml&#x27;
adding &#x27;sky/utils/kubernetes/rsync_helper.sh&#x27;
adding &#x27;sky/utils/kubernetes/ssh_jump_lifecycle_manager.py&#x27;
adding &#x27;skypilot-0.8.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;skypilot-0.8.1.dist-info/METADATA&#x27;
adding &#x27;skypilot-0.8.1.dist-info/WHEEL&#x27;
adding &#x27;skypilot-0.8.1.dist-info/entry_points.txt&#x27;
adding &#x27;skypilot-0.8.1.dist-info/top_level.txt&#x27;
adding &#x27;skypilot-0.8.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built skypilot-0.8.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for skypilot-0.8.1-py3-none-any.whl
  - wheel&lt;0.46.0 not satisfied by version 0.46.1</pre>
