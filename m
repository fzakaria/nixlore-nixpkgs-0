From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: add libdeflate as a build dependency
Date: Wed, 25 Feb 2026 12:34:46 +0000
Message-ID: <492537.c3958969439@nixpkgs.nixlore.dev>
In-Reply-To: <492537@nixpkgs.nixlore.dev>
References: <492537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492537#issuecomment-3958969439
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492537`
Commit: `75642724eff74b689fed49fcc4143ba9568eed3a`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

  :x: 4 packages failed to build:

- deeptools
- deeptools.dist
- hap-py
- vep

  :white_check_mark: 24 packages built:

- angsd
- bcftools
- delly
- grenedalf
- htslib
- mosdepth
- octopus-caller
- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- samtools
- tiddit
- tiddit.dist

---

Error logs: `x86_64-linux`

hap-py
<pre>This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by &quot;boost_system&quot;
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of &quot;boost_system&quot; to CMAKE_PREFIX_PATH or set
  &quot;boost_system_DIR&quot; to a directory containing one of the above files.  If
  &quot;boost_system&quot; provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:32 (find_package)

-- Configuring incomplete, errors occurred!</pre>
