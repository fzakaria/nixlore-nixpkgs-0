From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.levenshtein: 0.27.4 -> 0.27.5
Date: Fri, 23 Oct 2026 01:11:20 +0000
Message-ID: <577601.patch.ebaa18e04722@nixpkgs.nixlore.dev>
In-Reply-To: <577601@nixpkgs.nixlore.dev>
References: <577601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577601/commits/ebaa18e04722d7afbb942e627af5cc1df7866ff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/levenshtein/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index bffe7e36ce9b..82105bb36fd3 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAtts: {
   pname = "levenshtein";
-  version = "0.27.4";
+  version = "0.27.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "Levenshtein";
     tag = "v${finalAtts.version}";
-    hash = "sha256-GPOiwbK1dV6lF3xiBCjzC3hXMWVVggvkviLHXSMU+Vs=";
+    hash = "sha256-W21aC2/dJ7IoK9SnGSqXsJx9/1lF4ymnPGOdMU+T7O4=";
   };
 
   build-system = [
