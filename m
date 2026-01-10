From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.usort: 1.1.0 -> 1.1.1
Date: Sat, 10 Jan 2026 07:53:58 +0000
Message-ID: <478663.patch.1484cad8d44f@nixpkgs.nixlore.dev>
In-Reply-To: <478663@nixpkgs.nixlore.dev>
References: <478663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478663/commits/1484cad8d44fec791fe3d02d4d13a2db9db9ee91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/usort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/usort/default.nix b/pkgs/development/python-modules/usort/default.nix
index 18fa3af34695..729aa9c420d6 100644
--- a/pkgs/development/python-modules/usort/default.nix
+++ b/pkgs/development/python-modules/usort/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "usort";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "usort";
     tag = "v${version}";
-    hash = "sha256-QnhpnuEt6j/QPmX29A0523QDh4o2QfaCoDI0YJpTc8Y=";
+    hash = "sha256-sSc6TpsErz+93+dlKk+RZnyZFAp7qjpNYMVCEW9lXds=";
   };
 
   build-system = [
