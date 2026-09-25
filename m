From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] tntnet: fix homepage
Date: Fri, 25 Sep 2026 22:34:01 +0000
Message-ID: <566989.patch.482fad7ee312@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/482fad7ee312ec41025e2590a0ae885084307e2c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tn/tntnet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tn/tntnet/package.nix b/pkgs/by-name/tn/tntnet/package.nix
index 01a9917cbaeb..6376d11d6f00 100644
--- a/pkgs/by-name/tn/tntnet/package.nix
+++ b/pkgs/by-name/tn/tntnet/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "http://www.tntnet.org/tntnet.html";
+    homepage = "https://github.com/maekitalo/tntnet";
     description = "Web server which allows users to develop web applications using C++";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21;
