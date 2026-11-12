From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailcap: added myself as maintainer
Date: Thu, 12 Nov 2026 11:55:56 +0000
Message-ID: <587156.patch.12d2f71eb131@nixpkgs.nixlore.dev>
In-Reply-To: <587156@nixpkgs.nixlore.dev>
References: <587156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587156/commits/12d2f71eb1316f4b16f7653c2109f2e3cd6cca26
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index 5ee63a260cb0..76c8ea1335f3 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Helper application and MIME type associations for file types";
     homepage = "https://pagure.io/mailcap";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ highghlow ];
     platforms = lib.platforms.all;
   };
 })
