From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x3270: remove with lib
Date: Fri, 29 Aug 2025 02:18:33 +0000
Message-ID: <438092.patch.6d1eef9fa3c0@nixpkgs.nixlore.dev>
In-Reply-To: <438092@nixpkgs.nixlore.dev>
References: <438092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438092/commits/6d1eef9fa3c02ba6e2a2b098b75198ad8e15a86e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x3/x3270/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 4cd7e1a1bf14..997349a24bc1 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -88,10 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
   ];
 
-  meta = with lib; {
+  meta = {
     description = "IBM 3270 terminal emulator for the X Window System";
     homepage = "https://x3270.bgp.nu/index.html";
-    license = licenses.bsd3;
-    maintainers = [ maintainers.anna328p ];
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.anna328p ];
   };
 })
