From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.medvol: 0.0.17 -> 0.0.18
Date: Thu, 25 Dec 2025 03:07:20 +0000
Message-ID: <473992.patch.b43cadbc6e3b@nixpkgs.nixlore.dev>
In-Reply-To: <473992@nixpkgs.nixlore.dev>
References: <473992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473992/commits/b43cadbc6e3b231dbae68a888029acda81cfbdaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/medvol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/medvol/default.nix b/pkgs/development/python-modules/medvol/default.nix
index d84be27050f6..30498103870b 100644
--- a/pkgs/development/python-modules/medvol/default.nix
+++ b/pkgs/development/python-modules/medvol/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "medvol";
-  version = "0.0.17";
+  version = "0.0.18";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "MIC-DKFZ";
     repo = "medvol";
     rev = "v${version}";
-    hash = "sha256-AuVTJvKalRXf/ObxXFk0aBVkqRffo4Ph5/LJ2vDK1nU=";
+    hash = "sha256-PUZZRF5KzfvwI335H1tnUtGa2+zdnL6J5NArqQWL7tM=";
   };
 
   build-system = [ setuptools ];
