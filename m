From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] argus-clients: fix homepage
Date: Fri, 25 Sep 2026 22:34:00 +0000
Message-ID: <566992.patch.10cdd1f7fcc7@nixpkgs.nixlore.dev>
In-Reply-To: <566992@nixpkgs.nixlore.dev>
References: <566992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566992/commits/10cdd1f7fcc7f4cd4df62835d97bb9effb9084f3
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argus-clients/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argus-clients/package.nix b/pkgs/by-name/ar/argus-clients/package.nix
index 85bdb5c20d43..e7f6c5dea193 100644
--- a/pkgs/by-name/ar/argus-clients/package.nix
+++ b/pkgs/by-name/ar/argus-clients/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       know what is going on in your network, right now or historically,
       you will find Argus a useful tool.
     '';
-    homepage = "http://qosient.com/argus";
+    homepage = "https://openargus.org";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
