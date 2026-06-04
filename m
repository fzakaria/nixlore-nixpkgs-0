From: "uncenter" <uncenter@uncenter.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icnsify: update license to gpl3Only
Date: Thu, 04 Jun 2026 14:32:42 +0000
Message-ID: <527990.patch.dcda9d238779@nixpkgs.nixlore.dev>
In-Reply-To: <527990@nixpkgs.nixlore.dev>
References: <527990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527990/commits/dcda9d238779e49c11f52bf15a481e2952496bd0
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icnsify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icnsify/package.nix b/pkgs/by-name/ic/icnsify/package.nix
index 7fd06c40a582..b5cd38dd3d78 100644
--- a/pkgs/by-name/ic/icnsify/package.nix
+++ b/pkgs/by-name/ic/icnsify/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Convert PNGs to .icns";
     homepage = "https://github.com/uncenter/icnsify";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ uncenter ];
     mainProgram = "icnsify";
   };
