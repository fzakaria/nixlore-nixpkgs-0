From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] mcaimi-st: update meta.homepage, modernize
Date: Thu, 24 Jul 2025 02:08:14 +0000
Message-ID: <427942.patch.f55945287895@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/f55945287895f6461ef285769cb7f195cc0daa21
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcaimi-st/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index 972b6523df16..30a3093cef8e 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation {
   pname = "mcaimi-st";
-  version = "0.pre+unstable=2021-08-30";
+  version = "0-unstable-2021-08-30";
 
   src = fetchFromGitHub {
     owner = "mcaimi";
@@ -40,12 +40,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
-    homepage = "https://github.com/gnotclub/xst";
+  meta = {
+    homepage = "https://github.com/mcaimi/st";
     description = "Suckless Terminal fork";
     mainProgram = "st";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
   };
 }
