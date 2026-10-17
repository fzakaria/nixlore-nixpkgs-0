From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dropbox-api: 0.1.4 -> 0.1.6
Date: Sat, 17 Oct 2026 07:17:41 +0000
Message-ID: <575160.patch.e9ecbcd175bf@nixpkgs.nixlore.dev>
In-Reply-To: <575160@nixpkgs.nixlore.dev>
References: <575160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575160/commits/e9ecbcd175bf72a2efc398f3a2641a4c6e5a5e77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-dropbox-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-dropbox-api/default.nix b/pkgs/development/python-modules/python-dropbox-api/default.nix
index 72febd4abe68..91f6d2e35d5f 100644
--- a/pkgs/development/python-modules/python-dropbox-api/default.nix
+++ b/pkgs/development/python-modules/python-dropbox-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-dropbox-api";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdr99";
     repo = "python-dropbox-api";
     tag = finalAttrs.version;
-    hash = "sha256-Ry2FsatM2pOxcnwdlPr1RFaHCEvbsaa+RAHxpav5leM=";
+    hash = "sha256-Jr6JkkQ4jOZ8ZEtGN6/ZqeTl5cADKOq8DKwq4LU3Glc=";
   };
 
   build-system = [ poetry-core ];
