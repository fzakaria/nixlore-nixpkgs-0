From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 338 -> 339
Date: Fri, 13 Nov 2026 19:46:24 +0000
Message-ID: <587814.patch.03381310cf27@nixpkgs.nixlore.dev>
In-Reply-To: <587814@nixpkgs.nixlore.dev>
References: <587814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587814/commits/03381310cf2745cad2292f2875787b0a32d0014a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-339-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index cbf392e73236..add26ed73411 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "338";
+  version = "339";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-w+STkyrfHfZP5Dr6PdQmucCXzqQV1Fusx8SGHmVPGbk=";
+    hash = "sha256-57jsc5s2kP/nfy73t+GxTrZ6ZI0OxwXPRWiQncysfjI=";
   };
 
   outputs = [
