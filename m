From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texmaker: 6.0.1 -> 6.0.2
Date: Tue, 11 Aug 2026 12:43:31 +0000
Message-ID: <551479.patch.2503debefbef@nixpkgs.nixlore.dev>
In-Reply-To: <551479@nixpkgs.nixlore.dev>
References: <551479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551479/commits/2503debefbefdb2c72cde14314543da76c012e76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texmaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/texmaker/package.nix b/pkgs/by-name/te/texmaker/package.nix
index 4df5ba4a9a23..e53c5d8803aa 100644
--- a/pkgs/by-name/te/texmaker/package.nix
+++ b/pkgs/by-name/te/texmaker/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texmaker";
-  version = "6.0.1";
+  version = "6.0.2";
 
   src = fetchurl {
     url = "https://www.xm1math.net/texmaker/texmaker-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-uMI13wzY/XcUzXDTte42MWOwJUqd6pGAeBuPDi5GyvY=";
+    hash = "sha256-Jey7FtFW7RUosxUR03ydp4WKLe8yi4fxf8h39X9ROc8=";
   };
 
   patches = [
