From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flirc: 3.27.15 -> 3.27.19
Date: Sat, 26 Sep 2026 14:56:15 +0000
Message-ID: <567182.patch.5565df60d7bb@nixpkgs.nixlore.dev>
In-Reply-To: <567182@nixpkgs.nixlore.dev>
References: <567182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567182/commits/5565df60d7bbd0fda44abd996c37c7698ec03e98
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flirc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flirc/package.nix b/pkgs/by-name/fl/flirc/package.nix
index 8cdba0579874..7bd05256a6a8 100644
--- a/pkgs/by-name/fl/flirc/package.nix
+++ b/pkgs/by-name/fl/flirc/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation {
   pname = "flirc";
-  version = "3.27.15";
+  version = "3.27.19";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20240626115121/http://apt.flirc.tv/arch/x86_64/flirc.latest.x86_64.tar.gz";
-    hash = "sha256-8bUsOsp5obJJdZU9QHfJnZKNAXJwi0nrHkSeDTE1Xa4=";
+    url = "https://web.archive.org/web/20260826023719if_/http://apt.flirc.tv/arch/x86_64/flirc.latest.x86_64.tar.gz";
+    hash = "sha256-oQCplncTkcpxnclyh0wqe2veoWEtIeSnEeDgN8Qi9fY=";
   };
 
   nativeBuildInputs = [
