From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] numworks-epsilon: add nyan to maintainers
Date: Sun, 06 Dec 2026 19:10:02 +0000
Message-ID: <598420.patch.0ec3383bfd7e@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/0ec3383bfd7eda3a81b0b3e115b23d75380cfc81
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index 772c3e7a164e..8c1069ca785c 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation rec {
     description = "Simulator for Epsilon, a High-performance graphing calculator operating system";
     homepage = "https://numworks.com/";
     license = lib.licenses.cc-by-nc-sa-40;
-    maintainers = with lib.maintainers; [ erikbackman ];
+    maintainers = with lib.maintainers; [
+      erikbackman
+      nyan
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
