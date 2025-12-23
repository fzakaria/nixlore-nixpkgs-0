From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-12-12 -> 0-unstable-2025-12-22
Date: Tue, 23 Dec 2025 08:32:19 +0000
Message-ID: <473522.patch.015bb141db57@nixpkgs.nixlore.dev>
In-Reply-To: <473522@nixpkgs.nixlore.dev>
References: <473522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473522/commits/015bb141db57de55a23c873a3f614e15d3034063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 0022cf0b6607..da5359b407d7 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -14,13 +14,13 @@
 
 gcc15Stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-12-12";
+  version = "0-unstable-2025-12-22";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "0d1e3f5feab571cccf761b1c1391ee7f50b5f101";
-    hash = "sha256-7XmvwYlqqn/IxR0eCLhkfrsY4omjICe6S2LCn55Sqgk=";
+    rev = "63ed87a8eb1d8d188b613bc9b8c48d7223a37dbb";
+    hash = "sha256-n8kKdv6e//v0yst6PW9PAnmB73W2lzlTdvvuELCePFY=";
   };
 
   nativeBuildInputs = [
