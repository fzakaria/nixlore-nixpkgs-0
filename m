From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: 11.11.1 -> 11.12.0
Date: Mon, 22 Sep 2025 07:05:30 +0000
Message-ID: <443672.c3317265357@nixpkgs.nixlore.dev>
In-Reply-To: <443672@nixpkgs.nixlore.dev>
References: <443672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443672#issuecomment-3317265357
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443672`
Commit: [`849b54c175517d7b0251e064ef0c08710970e06e`](https://github.com/NixOS/nixpkgs/commit/849b54c175517d7b0251e064ef0c08710970e06e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/849b54c175517d7b0251e064ef0c08710970e06e..pull/443672/head))
Merge: [`6b877c89af5343a3aa0a3437270bfff204e8c18e`](https://github.com/NixOS/nixpkgs/commit/6b877c89af5343a3aa0a3437270bfff204e8c18e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17902327219

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- pfstools
- pfstools.dev
- pfstools.man

  :x: 3 packages failed to build:

- sage
- sageWithDoc
- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 92 packages built:

- auto-multiple-choice
- bicgl
- bicpl
- conglomerate
- cqrlog
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dosbox-x
- ezminc
- fbcat
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- fped
- geeqie
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- kstars
- latex2html
- manga-cli
- mpvScripts.convert
- mup
- netpbm
- netpbm.bin
- netpbm.dev
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pcb
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- pnglatex (python313Packages.pnglatex)
- pnglatex.dist (python313Packages.pnglatex.dist)
- polymake
- protontricks
- protontricks.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pnglatex
- python312Packages.pnglatex.dist
- singular
- sng
- sng.man
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tuxpaint
- xplanet
- yad

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # Adding manifests...
docker # Done.
docker # [ 1136.237682] dockerd[871]: time=&quot;2025-09-22T03:13:06.268798981Z&quot; level=info msg=&quot;Layer sha256:ceaac85cb0837ebe01ba634c9d6a06f9f876e012b3ea61535336d56937edeec2 cleaned up&quot;
docker # [ 1136.306990] dockerd[871]: time=&quot;2025-09-22T03:13:06.340291028Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [ 1136.345502] dockerd[871]: time=&quot;2025-09-22T03:13:06.378006156Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [ 1136.378782] dockerd[871]: time=&quot;2025-09-22T03:13:06.412106021Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [ 1136.391765] dockerd[871]: time=&quot;2025-09-22T03:13:06.425114658Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)</pre>

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- pfstools
- pfstools.dev
- pfstools.man

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 85 packages built:

- auto-multiple-choice
- bicgl
- bicpl
- conglomerate
- cqrlog
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dosbox-x
- ezminc
- fbcat
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- fped
- geeqie
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- kstars
- latex2html
- manga-cli
- mpvScripts.convert
- mup
- netpbm
- netpbm.bin
- netpbm.dev
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pcb
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- pnglatex (python313Packages.pnglatex)
- pnglatex.dist (python313Packages.pnglatex.dist)
- polymake
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pnglatex
- python312Packages.pnglatex.dist
- sage
- sageWithDoc
- singular
- sng
- sng.man
- steamtinkerlaunch
- steamtinkerlaunch.steamcompattool
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tuxpaint
- xplanet
- yad

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nixosTests.simple

  :white_check_mark: 63 packages built:

- auto-multiple-choice
- bicgl
- bicpl
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- latex2html
- manga-cli
- netpbm
- netpbm.bin
- netpbm.dev
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- pnglatex (python313Packages.pnglatex)
- pnglatex.dist (python313Packages.pnglatex.dist)
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pnglatex
- python312Packages.pnglatex.dist
- singular
- sng
- sng.man
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- xplanet

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- nixosTests.simple
- sage
- sageWithDoc
- singular

  :white_check_mark: 65 packages built:

- auto-multiple-choice
- bicgl
- bicpl
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- latex2html
- manga-cli
- netpbm
- netpbm.bin
- netpbm.dev
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- pnglatex (python313Packages.pnglatex)
- pnglatex.dist (python313Packages.pnglatex.dist)
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pnglatex
- python312Packages.pnglatex.dist
- sng
- sng.man
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- xplanet

---

Error logs: `aarch64-darwin`

singular
<pre>&gt;&lt;lib rootsmr (d2t d2t_singular/rootsmr_lib.doc==&gt;d2t_singular/rootsmr_lib.tex(nrRootsProbab)(nrRootsDeterm)(symsignature)(sturmquery)(matbil)(matmult)(tracemult)(coords)(randcharpoly)(verify)(randlinpoly)(powersums)(symmfunc)(univarpoly)(qbase)==&gt;d2t_singular/rootsmr_lib.tex)
&gt;&lt;lib rootsur (d2t d2t_singular/rootsur_lib.doc==&gt;d2t_singular/rootsur_lib.tex(isuni)(whichvariable)(varsigns)(boundBuFou)(boundposDes)(boundDes)(allrealst)(maxabs)(allreal)(sturm)(sturmseq)(sturmha)(sturmhaseq)(reverse)(nrroots)(isparam)==&gt;d2t_singular/rootsur_lib.tex)
&gt;&lt;lib cimonom (d2t d2t_singular/cimonom_lib.doc==&gt;d2t_singular/cimonom_lib.tex(BelongSemig)(MinMult)(CompInt)==&gt;d2t_singular/cimonom_lib.tex)
&gt;&lt;lib gfan (d2t d2t_singular/gfan_lib.doc==&gt;d2t_singular/gfan_lib.tex(fullSpace)(origin)(positiveOrthant)(ambientDimension)(canonicalizeCone)(codimension)(coneViaPoints)(coneViaInequalities)(coneLink)(containsAsFace)(containsInSupport)(containsPositiveVector)(containsRelatively)(convexHull)(convexIntersection)(dimension)(dualCone)(equations)(faceContaining)(facets)(generatorsOfLinealitySpace)(generatorsOfSpan)(getLinearForms)(getMultiplicity)(inequalities)(isFullSpace)(isOrigin)(isSimplicial)(linealityDimension)(linealitySpace)(negatedCone)(polytopeViaInequalities)(polytopeViaPoints)(quotientLatticeBasis)(randomPoint)(rays)(relativeInteriorPoint)(semigroupGenerator)(setLinearForms)(setMultiplicity)(span)(uniquePoint)(containsInCollection)(emptyFan)(fanViaCones)(fullFan)(fVector)(getCone)(insertCone)(isCompatible)(isPure)(nmaxcones)(ncones)(numberOfConesOfDimension)(removeCone)(dualPolytope)(newtonPolytope)(vertices)(onesVector)==&gt;d2t_singular/gfan_lib.tex)
&gt;&lt;lib gitfan (d2t d2t_singular/gitfan_lib.doc==&gt;d2t_singular/gitfan_lib.tex(isAface)(afaces)(fullDimImages)(minimalAfaces)(orbitCones)(GITcone)(GITfan)(GITfanFromOrbitCones)(GITfanParallel)(movingCone)(computeAfaceOrbits)(minimalAfaceOrbits)(orbitConeOrbits)(minimalOrbitConeOrbits)(intersectOrbitsWithMovingCone)(groupActionOnQImage)(groupActionOnHashes)(permutationToIntvec)(evaluateProduct)(GITfanSymmetric)(GITfanParallelSymmetric)(bigintToBinary)(applyPermutationToIntvec)(hashToCone)(hashesToFan)(gitCone)==&gt;d2t_singular/gitfan_lib.tex)
&gt;&lt;lib polymake (d2t d2t_singular/polymake_lib.doc==&gt;d2t_singular/polymake_lib.tex{triangulations}{secondaryPolytope}{cycleLength}{splitPolygon}{eta}{findOrientedBoundary}{cyclePoints}{latticeArea}{picksFormula}{ellipticNF}==&gt;d2t_singular/polymake_lib.tex)
&gt;&lt;lib realizationMatroids (d2t d2t_singular/realizationMatroids_lib.doc==&gt;d2t_singular/realizationMatroids_lib.tex(realizationDim)(irrRealizationDim)(realizationDimPoly)==&gt;d2t_singular/realizationMatroids_lib.tex)
&gt;&lt;lib tropical (d2t d2t_singular/tropical_lib.doc==&gt;d2t_singular/tropical_lib.tex(tropicalLifting)(displayTropicalLifting)(puiseuxExpansion)(displayPuiseuxExpansion)(tropicalCurve)(drawTropicalCurve)
**** Error: while running example drawTropicalCurve from d2t_singular/tropical_lib.doc:610.
Call: &#x27;../Singular/Singular  -teqr12345678 --no-rc ./examples/drawTropicalCurve.sing &gt; ./examples/drawTropicalCurve.res&#x27;
make[4]: *** [Makefile-docbuild:180: d2t_singular/tropical_lib.tex] Error 1

**** Error: non-zero exit status of system call: &#x27;make -f Makefile-docbuild  --no-print-directory -s TAG=&#x27;-tag gfan&#x27; VERBOSE=1 ./d2t_singular/tropical_lib.tex&#x27;: Inappropriate ioctl for device
make[3]: *** [Makefile-docbuild:173: singular.tex] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-build-singular-4.4.1.drv-43204-418209760/source/doc&#x27;
make[2]: *** [Makefile:633: all-local] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-build-singular-4.4.1.drv-43204-418209760/source/doc&#x27;
make[1]: *** [Makefile:629: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-singular-4.4.1.drv-43204-418209760/source&#x27;
make: *** [Makefile:480: all] Error 2</pre>
