From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] ratox: fix homepage
Date: Fri, 25 Sep 2026 22:33:55 +0000
Message-ID: <566990.patch.076e4ae9562d@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/076e4ae9562d3736216b2c2405b094f48bd10f37
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ratox/package.nix b/pkgs/by-name/ra/ratox/package.nix
index 499b5e788b06..dd8acb713934 100644
--- a/pkgs/by-name/ra/ratox/package.nix
+++ b/pkgs/by-name/ra/ratox/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   meta = {
     description = "FIFO based tox client";
     mainProgram = "ratox";
-    homepage = "http://ratox.2f30.org/";
+    homepage = "https://git.2f30.org/ratox/file/README.html";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
   };
