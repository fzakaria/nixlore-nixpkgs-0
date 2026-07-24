From: "todork" <todork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kicad:Kikit fails to build again
Date: Fri, 24 Jul 2026 15:50:36 +0000
Message-ID: <545160.c5071740444@nixpkgs.nixlore.dev>
In-Reply-To: <545160@nixpkgs.nixlore.dev>
References: <545160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545160#issuecomment-5071740444
X-GitHub-Login: todork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meanwhile there was an update in which kikit-1.8.0 was included but without positive success
```
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.8.0 in the output of the command /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit --version
kikit, version 1.8.0
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kikit
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The 'kikit' derivation has version '1.8.0' but .dist-info/METADATA specifies version '0+unknown'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
error: Cannot build '/nix/store/n15r7nf8k0ch50h2s8ry4vhfhrw7wdvk-kikit-1.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
         /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
error: Cannot build '/nix/store/lnfc47ac75p4wcc5i0v0sfbcxbv0iva8-kicadaddon-kikit-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g6zrvqb3vikwgim8arjlma8xn15jphis-kicadaddon-kikit-1.8.0
error: Cannot build '/nix/store/60ad0v45lz3ax0c1zqi7l97l7ik5awi6-kicad-10.0.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lx8q3faxy8mhhmihjyqc43m2098rgdb-kicad-10.0.4
error: Cannot build '/nix/store/psb32ksxazwhy21084dc89qksw8x43a7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hbp9x7m02mzdan59hxx5wa1d70ajhdsj-system-path
error: Cannot build '/nix/store/h91gbjvif4ajc06rxbx7x4nkf32gna3l-nixos-system-nixos-26.11pre1040357.e2587caef70c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gmrai4xybxk8za6jbjiz4qrk7b757p8i-nixos-system-nixos-26.11pre1040357.e2587caef70c
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
