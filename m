From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] selendroid: fix homepage
Date: Sat, 26 Sep 2026 10:26:35 +0000
Message-ID: <567139.patch.cc0c9913a7d2@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/cc0c9913a7d260b880e08594c9f096f766da97ef
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selendroid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/selendroid/package.nix b/pkgs/by-name/se/selendroid/package.nix
index 656297f77272..dd4affc7e286 100644
--- a/pkgs/by-name/se/selendroid/package.nix
+++ b/pkgs/by-name/se/selendroid/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://selendroid.io/";
+    homepage = "https://selendroid.github.io/selendroid.io/";
     description = "Test automation for native or hybrid Android apps and the mobile web";
     maintainers = [ ];
     platforms = lib.platforms.all;
