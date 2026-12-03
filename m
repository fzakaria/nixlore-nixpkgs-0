From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-mh: 1.0.30 -> 1.0.31
Date: Thu, 03 Dec 2026 05:11:10 +0000
Message-ID: <596915.patch.5c7f29b0aa1d@nixpkgs.nixlore.dev>
In-Reply-To: <596915@nixpkgs.nixlore.dev>
References: <596915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596915/commits/5c7f29b0aa1d80e2ccf3834a05b4d3a2cd773627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-mh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mh/default.nix b/pkgs/development/python-modules/pytest-mh/default.nix
index 2d2432a1d720..e7a7b5430e9a 100644
--- a/pkgs/development/python-modules/pytest-mh/default.nix
+++ b/pkgs/development/python-modules/pytest-mh/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-mh";
-  version = "1.0.30";
+  version = "1.0.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "next-actions";
     repo = "pytest-mh";
     tag = finalAttrs.version;
-    hash = "sha256-nmRM0LEA93LaCTexOCC5NjrldlriJALSWwTuYerxngc=";
+    hash = "sha256-pZq3+WXXV3r3BwxzD2JjPTteH08JZPQ0rWsDToa6B5o=";
   };
 
   build-system = [
