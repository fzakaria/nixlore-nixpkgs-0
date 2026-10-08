From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kati: add maintainer evanwporter
Date: Thu, 08 Oct 2026 05:04:27 +0000
Message-ID: <571611.patch.b351d023c6c4@nixpkgs.nixlore.dev>
In-Reply-To: <571611@nixpkgs.nixlore.dev>
References: <571611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571611/commits/b351d023c6c4a58aa993dab41f029afe34bedbfe
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kati/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kati/package.nix b/pkgs/by-name/ka/kati/package.nix
index ba1335339596..3023682f09a6 100644
--- a/pkgs/by-name/ka/kati/package.nix
+++ b/pkgs/by-name/ka/kati/package.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/google/kati";
     platforms = lib.platforms.all;
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danielfullmer ];
+    maintainers = with lib.maintainers; [
+      danielfullmer
+      evanwporter
+    ];
   };
 })
