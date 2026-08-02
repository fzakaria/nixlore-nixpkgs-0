From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] maintainers: fix typos
Date: Sun, 02 Aug 2026 16:32:01 +0000
Message-ID: <548474.patch.b28d642b6d75@nixpkgs.nixlore.dev>
In-Reply-To: <548474@nixpkgs.nixlore.dev>
References: <548474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548474/commits/b28d642b6d75b2f60bff112a1eafe78d3aa0a316
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 maintainers/scripts/dep-licenses.sh            | 2 +-
 maintainers/scripts/haskell/update-stackage.sh | 2 +-
 maintainers/scripts/sha-to-sri.py              | 2 +-
 maintainers/scripts/update-octave-packages     | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/dep-licenses.sh b/maintainers/scripts/dep-licenses.sh
index 816dcf6d7f76..aeaff532a830 100755
--- a/maintainers/scripts/dep-licenses.sh
+++ b/maintainers/scripts/dep-licenses.sh
@@ -36,7 +36,7 @@ sed '
 
 if test $(wc -l "$tmp/filter.sed" | sed 's/ .*//') == 0; then
   echo 1>&2 "
-No derivation mentionned in the stack trace.  Either your derivation does
+No derivation mentioned in the stack trace.  Either your derivation does
 not use stdenv.mkDerivation or you forgot to use the stdenv adapter named
 traceDrvLicenses.
 
diff --git a/maintainers/scripts/haskell/update-stackage.sh b/maintainers/scripts/haskell/update-stackage.sh
index 02559e16572b..ea10c57b9011 100755
--- a/maintainers/scripts/haskell/update-stackage.sh
+++ b/maintainers/scripts/haskell/update-stackage.sh
@@ -34,7 +34,7 @@ fi
 # Stackage solver to use, LTS or Nightly
 # (should be capitalized like the display name)
 SOLVER=LTS
-# Stackage solver verson, if any. Use latest if empty
+# Stackage solver version, if any. Use latest if empty
 VERSION=
 TMP_TEMPLATE=update-stackage.XXXXXXX
 readonly SOLVER
diff --git a/maintainers/scripts/sha-to-sri.py b/maintainers/scripts/sha-to-sri.py
index bb02a84e7cac..9f8b1f3d3d48 100755
--- a/maintainers/scripts/sha-to-sri.py
+++ b/maintainers/scripts/sha-to-sri.py
@@ -166,7 +166,7 @@ def atomicFileUpdate(target: Path):
 
     Yields a pair `(original, new)` of open files.
     `original` is the pre-existing file at `target`, open for reading;
-    `new` is an empty, temporary file in the same filder, open for writing.
+    `new` is an empty, temporary file in the same folder, open for writing.
 
     Upon exiting the context, the files are closed; if no exception was
     raised, `new` (atomically) replaces the `target`, otherwise it is deleted.
diff --git a/maintainers/scripts/update-octave-packages b/maintainers/scripts/update-octave-packages
index 49ff2ef71e6b..43b1b3ef58a8 100755
--- a/maintainers/scripts/update-octave-packages
+++ b/maintainers/scripts/update-octave-packages
@@ -30,7 +30,7 @@ INDEX = "https://raw.githubusercontent.com/gnu-octave/packages/main/packages"
 """url of Octave packages' source on GitHub"""
 
 EXTENSIONS = ['tar.gz', 'tar.bz2', 'tar', 'zip']
-"""Permitted file extensions. These are evaluated from left to right and the first occurance is returned."""
+"""Permitted file extensions. These are evaluated from left to right and the first occurrence is returned."""
 
 PRERELEASES = False
 
