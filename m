From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.agate-excel: 0.4.2 -> 0.4.3
Date: Wed, 11 Nov 2026 23:12:20 +0000
Message-ID: <586960.patch.f20b6111281d@nixpkgs.nixlore.dev>
In-Reply-To: <586960@nixpkgs.nixlore.dev>
References: <586960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586960/commits/f20b6111281d7c7d1173411fc05f4204b46fdf60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate-excel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agate-excel/default.nix b/pkgs/development/python-modules/agate-excel/default.nix
index 5367dab12476..1f94a691a668 100644
--- a/pkgs/development/python-modules/agate-excel/default.nix
+++ b/pkgs/development/python-modules/agate-excel/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agate-excel";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wireservice";
     repo = "agate-excel";
     tag = finalAttrs.version;
-    hash = "sha256-sKy7NaRhJ4KYOOUKuNs0SGutUn8XEmSeQFQ/57gTGCg=";
+    hash = "sha256-5l27WJ6wJwd06l61SWPlWMj4X8bT3LvnQypisLvEXB0=";
   };
 
   build-system = [ setuptools ];
