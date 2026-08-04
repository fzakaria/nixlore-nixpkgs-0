From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mk-kde-derivation: remove no longer needed license overrides
Date: Tue, 04 Aug 2026 10:23:02 +0000
Message-ID: <549090.patch.82ab66f8df6a@nixpkgs.nixlore.dev>
In-Reply-To: <549090@nixpkgs.nixlore.dev>
References: <549090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549090/commits/82ab66f8df6ace39eb7593237711d72878c07d02
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 22 ----------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 1c53a4a45af3..6635b6cf9dc0 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -35,25 +35,8 @@ let
       # https://invent.kde.org/kdevelop/kdevelop/-/blob/master/LICENSES/LicenseRef-MIT-KDevelop-Ideal.txt
       "LicenseRef-MIT-KDevelop-Ideal" = lib.licenses.mit;
 
-      "FSFULLR" = {
-        spdxId = "FSFULLR";
-        fullName = "FSF Unlimited License (with License Retention)";
-      };
-
-      "W3C-20150513" = {
-        spdxId = "W3C-20150513";
-        fullName = "W3C Software Notice and Document License (2015-05-13)";
-      };
-
-      "LGPL" = lib.licenses.lgpl2Plus;
-
-      # Technically not exact
-      "bzip2-1.0.6" = lib.licenses.bsdOriginal;
-
       # FIXME: typo lol
       "ICS" = lib.licenses.isc;
-      "BSD-2-Clauses" = lib.licenses.bsd2;
-      "BSD-3-clause" = lib.licenses.bsd3;
       "BSD-3-Clauses" = lib.licenses.bsd3;
 
       # These are only relevant to Qt commercial users
@@ -62,13 +45,8 @@ let
       "LicenseRef-Qt-Commercial-exception-1.0" = null;
 
       # FIXME: ???
-      "Qt-GPL-exception-1.0" = null;
       "LicenseRef-Qt-LGPL-exception-1.0" = null;
-      "Qt-LGPL-exception-1.1" = null;
       "LicenseRef-Qt-exception" = null;
-      "GCC-exception-3.1" = null;
-      "Bison-exception-2.2" = null;
-      "Font-exception-2.0" = null;
       None = null;
     };
 
