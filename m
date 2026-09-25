From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] tntdb: fix homepage
Date: Fri, 25 Sep 2026 22:34:02 +0000
Message-ID: <566989.patch.90ad3beb4019@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/90ad3beb40198d8edbfbdd76c1c78704b70caa2c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tn/tntdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tn/tntdb/package.nix b/pkgs/by-name/tn/tntdb/package.nix
index 3a5a124691ce..1e451b8d5d73 100644
--- a/pkgs/by-name/tn/tntdb/package.nix
+++ b/pkgs/by-name/tn/tntdb/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "http://www.tntnet.org/tntdb.html";
+    homepage = "https://github.com/maekitalo/tntdb";
     description = "C++ library which makes accessing SQL databases easy and robust";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21;
