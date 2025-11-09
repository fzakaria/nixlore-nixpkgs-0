From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asgineer: 0.9.3 -> 0.9.5
Date: Sun, 09 Nov 2025 13:23:44 +0000
Message-ID: <460049.patch.5bac3ea83e45@nixpkgs.nixlore.dev>
In-Reply-To: <460049@nixpkgs.nixlore.dev>
References: <460049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460049/commits/5bac3ea83e45cc71a1db9c3fac3450e5780acad0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asgineer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asgineer/default.nix b/pkgs/development/python-modules/asgineer/default.nix
index b824c24f3287..6d95f8d71a54 100644
--- a/pkgs/development/python-modules/asgineer/default.nix
+++ b/pkgs/development/python-modules/asgineer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "asgineer";
-  version = "0.9.3";
+  version = "0.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "asgineer";
     tag = "v${version}";
-    hash = "sha256-Uk1kstEBt321BVeNcfdhZuonmm1i9IXSBnZLa4eDS2E=";
+    hash = "sha256-8qI5eHt+UmQGZNCn12Iup9dIVd+aI6r3Z1R+u+SziMc=";
   };
 
   build-system = [ flit-core ];
