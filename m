From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.4-unstable-2026-04-02 -> 1.9.4-unstable-2026-04-14
Date: Wed, 15 Apr 2026 09:10:38 +0000
Message-ID: <510233.patch.60a90b25ded5@nixpkgs.nixlore.dev>
In-Reply-To: <510233@nixpkgs.nixlore.dev>
References: <510233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510233/commits/60a90b25ded5e9dad77e50a9c919c40ffa4dcd6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 2c6e22c3a5a1..333aeb46c4ac 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.4-unstable-2026-04-02";
+  version = "1.9.4-unstable-2026-04-14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "15f607130149540841a0e7700cc4193e80408987";
-    hash = "sha256-QVTkVMlzeYwOmki7K8iUyHI1NsQkCRhupmw6hzPDhL0=";
+    rev = "9f671c6a577d19520ee3afd6e1a93bb35c10582c";
+    hash = "sha256-lZqVi8NakD7a0xCXLNWrbU3Rt1sR6EsWULsBvFM5Klc=";
   };
 
   build-system = with python3Packages; [
