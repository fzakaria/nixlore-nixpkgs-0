From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud34: 34.0.5 -> 34.0.6
Date: Fri, 13 Nov 2026 08:52:22 +0000
Message-ID: <587563.patch.30ccc78c5fbb@nixpkgs.nixlore.dev>
In-Reply-To: <587563@nixpkgs.nixlore.dev>
References: <587563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587563/commits/30ccc78c5fbbfb18f694a514c33f208b59b7cb3c
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 7c62705dc55b..801885dcb09a 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -63,8 +63,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.5";
-    hash = "sha256-BOw93fRlyfLCqebuXzm4GDmdTz1YFVb0HQhyvutZsKk=";
+    version = "34.0.6";
+    hash = "sha256-Hs7eBue+iTiMjBF+srf+J6i1Fx0vWlfGvDJHKBpWY4k=";
     packages = nextcloud34Packages;
   };
 
