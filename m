From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qcoro: 0.12.0 -> 0.13.0
Date: Sat, 14 Feb 2026 04:28:48 +0000
Message-ID: <490292.patch.058b11bdd900@nixpkgs.nixlore.dev>
In-Reply-To: <490292@nixpkgs.nixlore.dev>
References: <490292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490292/commits/058b11bdd900cb6bedbf0194e117c61599ebfcae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qcoro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
index f4204439a36f..6cb3c0cfc87d 100644
--- a/pkgs/development/libraries/qcoro/default.nix
+++ b/pkgs/development/libraries/qcoro/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qcoro";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "danvratil";
     repo = "qcoro";
     rev = "v${version}";
-    sha256 = "sha256-NF+va2pS2NJt4OE+yfN/jVnfkueBdjoyg2lQJhMRWe4=";
+    sha256 = "sha256-+uArJ9wuq/Cu8/P81xktPLAs6GH13RFepqhdqOof0Jo=";
   };
 
   outputs = [
