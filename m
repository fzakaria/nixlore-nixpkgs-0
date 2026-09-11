From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] texpresso: add stephen-huan to maintainers
Date: Fri, 11 Sep 2026 02:08:27 +0000
Message-ID: <562080.patch.a912e6bf5655@nixpkgs.nixlore.dev>
In-Reply-To: <562080@nixpkgs.nixlore.dev>
References: <562080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562080/commits/a912e6bf5655e84654f6f7e0719796cf69cd85c3
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texpresso/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index 95159eb93718..2c32349267cb 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -84,7 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs.src.meta) homepage;
     description = "Live rendering and error reporting for LaTeX";
     mainProgram = "texpresso";
-    maintainers = with lib.maintainers; [ nickhu ];
+    maintainers = with lib.maintainers; [
+      nickhu
+      stephen-huan
+    ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
