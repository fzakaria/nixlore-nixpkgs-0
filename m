From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update package.nix
Date: Thu, 25 Sep 2025 04:25:30 +0000
Message-ID: <445942.patch.74c87429eecb@nixpkgs.nixlore.dev>
In-Reply-To: <445942@nixpkgs.nixlore.dev>
References: <445942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445942/commits/74c87429eecb5a91178c51e7006543a8023e3a5d
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base24-schemes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/base24-schemes/package.nix b/pkgs/by-name/ba/base24-schemes/package.nix
index ec5db63f625d..aa76fb772b29 100644
--- a/pkgs/by-name/ba/base24-schemes/package.nix
+++ b/pkgs/by-name/ba/base24-schemes/package.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "All the color schemes for use in base24 packages";
-    homepage = "https://github.com/tinted-theming/schemes";
+    description = "";
+    homepage = "";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [fe2-Nyxar];
+    maintainers = with lib.maintainers; [ fe2-Nyxar ];
   };
 })
