From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/tcl: document versioned package sets
Date: Mon, 28 Sep 2026 09:05:24 +0000
Message-ID: <567788.patch.66fd2286b69f@nixpkgs.nixlore.dev>
In-Reply-To: <567788@nixpkgs.nixlore.dev>
References: <567788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567788/commits/66fd2286b69f704c2bbf819c499bfcec9814a27a
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/tcl.section.md | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/tcl.section.md b/doc/languages-frameworks/tcl.section.md
index ff1a978304d3..836e40902bd7 100644
--- a/doc/languages-frameworks/tcl.section.md
+++ b/doc/languages-frameworks/tcl.section.md
@@ -4,8 +4,11 @@
 
 Tcl interpreters are available under the `tcl` and `tcl-X_Y` attributes, where `X_Y` is the Tcl version.
 
-Tcl libraries are available in the `tclPackages` attribute set.
-They are only guaranteed to work with the default Tcl version, but will probably also work with others thanks to the [stubs mechanism](https://wiki.tcl-lang.org/page/Stubs).
+Tcl libraries are available in the `tcl8Packages` and `tcl9Packages` attribute sets.
+They are only guaranteed to work with the corresponding Tcl version,
+but will probably also work if just the major version is the same (eg. 9.0 and 9.1) thanks to the [stubs mechanism](https://wiki.tcl-lang.org/page/Stubs).
+If the Tcl version isn't important, use `tclPackages` instead,
+which defaults to the version of the top-level `tcl`.
 
 ## Packaging guide {#sec-language-tcl-packaging}
 
