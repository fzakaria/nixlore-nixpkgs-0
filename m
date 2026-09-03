From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vcard: Specify package categories
Date: Thu, 03 Sep 2026 21:03:16 +0000
Message-ID: <559645.patch.08e5a79dfd9d@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645/commits/08e5a79dfd9d5c7fffda583a4b96bd4abfba4e2e
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcard/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
index 88ac1992cd90..e376e964f078 100644
--- a/pkgs/development/python-modules/vcard/default.nix
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -36,5 +36,14 @@ buildPythonPackage rec {
     license = lib.licenses.agpl3Plus;
     mainProgram = "vcard";
     maintainers = with lib.maintainers; [ l0b0 ];
+    categories = with lib.categories; [
+      implementedIn.python
+      interface.commandline
+      role.program
+      scope.utility
+      use.checking
+      worksWith.file
+      worksWith.pim
+    ];
   };
 }
