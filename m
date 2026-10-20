From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-calamine: 0.8.3 -> 0.10.0
Date: Tue, 20 Oct 2026 10:21:45 +0000
Message-ID: <576325.patch.4e7195b701c4@nixpkgs.nixlore.dev>
In-Reply-To: <576325@nixpkgs.nixlore.dev>
References: <576325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576325/commits/4e7195b701c4414ac5c1f26b56a2edd326fd10da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-calamine/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-calamine/default.nix b/pkgs/development/python-modules/python-calamine/default.nix
index ffadaa09d098..dc6f22bbe7e1 100644
--- a/pkgs/development/python-modules/python-calamine/default.nix
+++ b/pkgs/development/python-modules/python-calamine/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "python-calamine";
-  version = "0.8.3";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dimastbk";
     repo = "python-calamine";
     tag = "v${version}";
-    hash = "sha256-7P75jGsBMfdC6AusyRTdOx0NA3kadReacLUm9tY551g=";
+    hash = "sha256-QIvJsnmILAa/7974yXMuq35f0XUv+VZLcVhvm81GgKg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ESp1ig2IQqN3TOcAMQ1vHCeeJMuj3cYs0O+8w8NA/2k=";
+    hash = "sha256-+2ibQZXQE3cRcvvgl4uhxy/b6tiQzJdO7RsuhjOy7hY=";
   };
 
   buildInputs = [ libiconv ];
