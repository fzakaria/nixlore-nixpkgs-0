From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 16:02:17 +0000
Message-ID: <578828.c6399885504@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#issuecomment-6399885504
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578828`
Commit: `738ba3096ceacd6bad105ce7af3d4fe9eb9f8336`

---
### `x86_64-linux`

  ⏩ 49 packages marked as broken and skipped:

- alist
- darling-dmg
- gfal2
- haskellPackages.HFuse
- hepmc3
- herwig
- libguestfs
- applgrid
- gfal2-util
- ns-3
- apfelgrid
- pfsshell
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.guestfs
- python313Packages.hepdata-converter
- python313Packages.hepmc3
- python313Packages.rivet
- python313Packages.root
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.guestfs
- python314Packages.hepdata-converter
- python314Packages.hepmc3
- python313Packages.rucio
- python314Packages.rivet
- python314Packages.root
- python314Packages.rucio
- python314Packages.xrootd
- rivet
- root
- rucio
- sbclPackages.cl-fuse
- sbclPackages.cl-fuse-meta-fs
- seadrive-fuse
- thepeg
- sbclPackages.query-fs
- virt-v2v
- xfitter
- xrootd
- yoda-with-root
- python313Packages.snakemake-storage-plugin-xrootd
- seadrive-gui
- diffoscope
- vagrant
- python314Packages.snakemake-storage-plugin-xrootd

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- fuse2
- hpe-ltfs

  ❌ 1 package failed to build:

- nak

  ✅ 17 packages built:

- copyparty-min
- pcloud
- dpt-rp1-py
- python313Packages.dissect
- python313Packages.fusepy
- python313Packages.dissect-target
- mtkclient
- python313Packages.htmllistparse
- python314Packages.fusepy
- python313Packages.acquire
- qemu-python-utils
- copyparty-most
- python314Packages.htmllistparse
- copyparty-full-buggy
- copyparty
- lutris
- lutris-free

---

nak
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/yajirdn37w0hx1m1g2vcvrqx3vcq124b-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Building subPackage .
Building subPackage ./nostrfs
Building subPackage ./nostrfs_cgo
# github.com/winfsp/cgofuse/fuse
vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go:119:10: fatal error: fuse.h: No such file or directory
  119 | #include &lt;fuse.h&gt;
      |          ^~~~~~~~
compilation terminated.</pre>
