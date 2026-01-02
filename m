From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.commoncode: 32.4.0 -> 32.4.2
Date: Fri, 02 Jan 2026 00:03:18 +0000
Message-ID: <476077.patch.2334b7fd93bd@nixpkgs.nixlore.dev>
In-Reply-To: <476077@nixpkgs.nixlore.dev>
References: <476077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476077/commits/2334b7fd93bdc6c634ee488dcf9f29e39e334ae1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commoncode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index 87bf7d225fa7..2a4d0af5dd09 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "commoncode";
-  version = "32.4.0";
+  version = "32.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nexB";
     repo = "commoncode";
     tag = "v${version}";
-    hash = "sha256-k9E/Yz6G3IHJPf3BlscZNSL4Qk9WyGU3vXA+U+GwWA0=";
+    hash = "sha256-A2FE+qhLQahuAtptP3hCnIUgh7j61Wf02avO6DM0b5E=";
   };
 
   dontConfigure = true;
