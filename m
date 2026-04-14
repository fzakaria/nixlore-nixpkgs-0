From: "Richard Dinga" <dinga92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/licenses: add fmribSoftwareLibrary license
Date: Tue, 14 Apr 2026 13:46:09 +0000
Message-ID: <509978.patch.c0acac3a6a9f@nixpkgs.nixlore.dev>
In-Reply-To: <509978@nixpkgs.nixlore.dev>
References: <509978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509978/commits/c0acac3a6a9f2d849a89fd9d1d12a2dadf2bdef8
X-GitHub-Login: dinga92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 416891232e84..3c7d17b199ef 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -621,6 +621,13 @@ lib.mapAttrs mkLicense (
       free = false;
     };
 
+    fmribSoftwareLibrary = {
+      fullName = "FMRIB Software Library Licence";
+      url = "https://fsl.fmrib.ox.ac.uk/fsl/docs/license.html";
+      free = false;
+      redistributable = false; # only free to redistribute "for non-commercial purposes"
+    };
+
     fontException = {
       spdxId = "Font-exception-2.0";
       fullName = "Font exception 2.0";
@@ -1608,7 +1615,10 @@ lib.mapAttrs mkLicense (
       spdxId = "ZPL-2.1";
       fullName = "Zope Public License 2.1";
     };
+<<<<<<< HEAD
 
+=======
+>>>>>>> 4c0839763 (lib/licenses: add fmribSoftwareLibrary license)
   }
   // {
     # TODO: remove legacy aliases
