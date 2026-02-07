From: "Peter-Winlett" <peter@winlett.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraria-server: correct SHA value
Date: Sat, 07 Feb 2026 00:41:36 +0000
Message-ID: <487806.patch.2046a79409b4@nixpkgs.nixlore.dev>
In-Reply-To: <487806@nixpkgs.nixlore.dev>
References: <487806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487806/commits/2046a79409b45116496db1ccd7f4524b0499b546
X-GitHub-Login: Peter-Lande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index 66f455e085fe..f87fa2089ddc 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${finalAttrs.urlVersion}.zip";
-    hash = "sha256-0yxPGpF86onS49M51tmFEvrs79BWykr3Z8VznVsfsI8=";
+    hash = "sha256-VLBjt8t3Z/aVZJs9gfiQLEHVx0/CsgNiaO5nBrKysHI=";
   };
 
   nativeBuildInputs = [
