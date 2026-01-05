From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Mon, 05 Jan 2026 23:53:01 +0000
Message-ID: <477313.c3712506419@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#issuecomment-3712506419
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477313`
Commit: [`53e3b2da7f1d624554cfbb056372dbace401459d`](https://github.com/NixOS/nixpkgs/commit/53e3b2da7f1d624554cfbb056372dbace401459d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53e3b2da7f1d624554cfbb056372dbace401459d..pull/477313/head))
Merge: [`61929cc592b2cce65e327a841b77f098ce484911`](https://github.com/NixOS/nixpkgs/commit/61929cc592b2cce65e327a841b77f098ce484911)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/20732579324

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python313Packages.cypari
- python313Packages.cypari.dist
- snappy-topology (python313Packages.snappy)
- snappy-topology.dist (python313Packages.snappy.dist)
- snappy-topology.doc (python313Packages.snappy.doc)
- python313Packages.spherogram
- python313Packages.spherogram.dist
- python314Packages.cypari
- python314Packages.cypari.dist
- python314Packages.snappy
- python314Packages.snappy.dist
- python314Packages.snappy.doc
- python314Packages.spherogram
- python314Packages.spherogram.dist

  :white_check_mark: 12 packages built:

- python313Packages.plink
- python313Packages.plink.dist
- python313Packages.snappy-15-knots
- python313Packages.snappy-15-knots.dist
- python313Packages.snappy-manifolds
- python313Packages.snappy-manifolds.dist
- python314Packages.plink
- python314Packages.plink.dist
- python314Packages.snappy-15-knots
- python314Packages.snappy-15-knots.dist
- python314Packages.snappy-manifolds
- python314Packages.snappy-manifolds.dist

---

Error logs: `x86_64-linux`

python313Packages.cypari
<pre>creating cypari.egg-info
writing cypari.egg-info/PKG-INFO
writing dependency_links to cypari.egg-info/dependency_links.txt
writing top-level names to cypari.egg-info/top_level.txt
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;patches/*.patch&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;pari_src&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-i386&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;gmp_src&#x27;
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	cython==3.0.11</pre>

python313Packages.spherogram
<pre>planarity_src/c/graphFunctionTable.h:91:16: note: declared here
   91 |         void (*fpHideEdge)();
      |                ^~~~~~~~~~
planarity_src/c/graphColorVertices_Extensions.c: In function ‘_ColorVertices_IdentifyVertices’:
planarity_src/c/graphColorVertices_Extensions.c:563:13: error: too many arguments to function ‘context-&gt;functions.fpIdentifyVertices’; expected 0, have 4
  563 |         if (context-&gt;functions.fpIdentifyVertices(theGraph, u, v, eBefore) != OK)
      |             ^~~~~~~                               ~~~~~~~~
planarity_src/c/graphFunctionTable.h:96:16: note: declared here
   96 |         int  (*fpIdentifyVertices)();
      |                ^~~~~~~~~~~~~~~~~~
planarity_src/c/graphColorVertices_Extensions.c: In function ‘_ColorVertices_RestoreVertex’:
planarity_src/c/graphColorVertices_Extensions.c:617:13: error: too many arguments to function ‘context-&gt;functions.fpRestoreVertex’; expected 0, have 1
  617 |         if (context-&gt;functions.fpRestoreVertex(theGraph) != OK)
      |             ^~~~~~~                            ~~~~~~~~
planarity_src/c/graphFunctionTable.h:94:16: note: declared here
   94 |         int  (*fpRestoreVertex)();
      |                ^~~~~~~~~~~~~~~
error: command &#x27;/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- python313Packages.cypari
- python313Packages.cypari.dist
- snappy-topology (python313Packages.snappy)
- snappy-topology.dist (python313Packages.snappy.dist)
- snappy-topology.doc (python313Packages.snappy.doc)
- python313Packages.spherogram
- python313Packages.spherogram.dist
- python314Packages.cypari
- python314Packages.cypari.dist
- python314Packages.snappy
- python314Packages.snappy.dist
- python314Packages.snappy.doc
- python314Packages.spherogram
- python314Packages.spherogram.dist

  :white_check_mark: 12 packages built:

- python313Packages.plink
- python313Packages.plink.dist
- python313Packages.snappy-15-knots
- python313Packages.snappy-15-knots.dist
- python313Packages.snappy-manifolds
- python313Packages.snappy-manifolds.dist
- python314Packages.plink
- python314Packages.plink.dist
- python314Packages.snappy-15-knots
- python314Packages.snappy-15-knots.dist
- python314Packages.snappy-manifolds
- python314Packages.snappy-manifolds.dist

---

Error logs: `aarch64-linux`

python313Packages.cypari
<pre>creating cypari.egg-info
writing cypari.egg-info/PKG-INFO
writing dependency_links to cypari.egg-info/dependency_links.txt
writing top-level names to cypari.egg-info/top_level.txt
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;patches/*.patch&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;pari_src&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-i386&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;gmp_src&#x27;
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	cython==3.0.11</pre>

python313Packages.spherogram
<pre>planarity_src/c/graphFunctionTable.h:91:16: note: declared here
   91 |         void (*fpHideEdge)();
      |                ^~~~~~~~~~
planarity_src/c/graphColorVertices_Extensions.c: In function ‘_ColorVertices_IdentifyVertices’:
planarity_src/c/graphColorVertices_Extensions.c:563:13: error: too many arguments to function ‘context-&gt;functions.fpIdentifyVertices’; expected 0, have 4
  563 |         if (context-&gt;functions.fpIdentifyVertices(theGraph, u, v, eBefore) != OK)
      |             ^~~~~~~                               ~~~~~~~~
planarity_src/c/graphFunctionTable.h:96:16: note: declared here
   96 |         int  (*fpIdentifyVertices)();
      |                ^~~~~~~~~~~~~~~~~~
planarity_src/c/graphColorVertices_Extensions.c: In function ‘_ColorVertices_RestoreVertex’:
planarity_src/c/graphColorVertices_Extensions.c:617:13: error: too many arguments to function ‘context-&gt;functions.fpRestoreVertex’; expected 0, have 1
  617 |         if (context-&gt;functions.fpRestoreVertex(theGraph) != OK)
      |             ^~~~~~~                            ~~~~~~~~
planarity_src/c/graphFunctionTable.h:94:16: note: declared here
   94 |         int  (*fpRestoreVertex)();
      |                ^~~~~~~~~~~~~~~
error: command &#x27;/nix/store/484f8q8xa48icqgdq9b67vhq8clcqjy9-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.cypari
- python313Packages.cypari.dist
- snappy-topology (python313Packages.snappy)
- snappy-topology.dist (python313Packages.snappy.dist)
- snappy-topology.doc (python313Packages.snappy.doc)
- python314Packages.cypari
- python314Packages.cypari.dist
- python314Packages.snappy
- python314Packages.snappy.dist
- python314Packages.snappy.doc

  :white_check_mark: 16 packages built:

- python313Packages.plink
- python313Packages.plink.dist
- python313Packages.snappy-15-knots
- python313Packages.snappy-15-knots.dist
- python313Packages.snappy-manifolds
- python313Packages.snappy-manifolds.dist
- python313Packages.spherogram
- python313Packages.spherogram.dist
- python314Packages.plink
- python314Packages.plink.dist
- python314Packages.snappy-15-knots
- python314Packages.snappy-15-knots.dist
- python314Packages.snappy-manifolds
- python314Packages.snappy-manifolds.dist
- python314Packages.spherogram
- python314Packages.spherogram.dist

---

Error logs: `x86_64-darwin`

python313Packages.cypari
<pre>creating cypari.egg-info
writing cypari.egg-info/PKG-INFO
writing dependency_links to cypari.egg-info/dependency_links.txt
writing top-level names to cypari.egg-info/top_level.txt
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;patches/*.patch&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;pari_src&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-i386&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;gmp_src&#x27;
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	cython==3.0.11</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.cypari
- python313Packages.cypari.dist
- snappy-topology (python313Packages.snappy)
- snappy-topology.dist (python313Packages.snappy.dist)
- snappy-topology.doc (python313Packages.snappy.doc)
- python314Packages.cypari
- python314Packages.cypari.dist
- python314Packages.snappy
- python314Packages.snappy.dist
- python314Packages.snappy.doc

  :white_check_mark: 16 packages built:

- python313Packages.plink
- python313Packages.plink.dist
- python313Packages.snappy-15-knots
- python313Packages.snappy-15-knots.dist
- python313Packages.snappy-manifolds
- python313Packages.snappy-manifolds.dist
- python313Packages.spherogram
- python313Packages.spherogram.dist
- python314Packages.plink
- python314Packages.plink.dist
- python314Packages.snappy-15-knots
- python314Packages.snappy-15-knots.dist
- python314Packages.snappy-manifolds
- python314Packages.snappy-manifolds.dist
- python314Packages.spherogram
- python314Packages.spherogram.dist

---

Error logs: `aarch64-darwin`

python313Packages.cypari
<pre>creating cypari.egg-info
writing cypari.egg-info/PKG-INFO
writing dependency_links to cypari.egg-info/dependency_links.txt
writing top-level names to cypari.egg-info/top_level.txt
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;patches/*.patch&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;pari_src&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Olinux-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Odarwin-i386&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-x86_64&#x27;
no previously-included directories found matching &#x27;pari_src/Omingw-i386&#x27;
warning: no files found matching &#x27;*&#x27; under directory &#x27;gmp_src&#x27;
writing manifest file &#x27;cypari.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	cython==3.0.11</pre>
