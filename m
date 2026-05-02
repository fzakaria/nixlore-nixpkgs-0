From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iscc: add liberodark to maintainers
Date: Sat, 02 May 2026 08:36:20 +0000
Message-ID: <515784.patch.ed33a0dc6d36@nixpkgs.nixlore.dev>
In-Reply-To: <515784@nixpkgs.nixlore.dev>
References: <515784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515784/commits/ed33a0dc6d366296f07a449f3dddfb4bf2b018f9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/iscc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index 66b4695118de..aa406e4e0a4c 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -65,7 +65,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://jrsoftware.org/isinfo.php";
     changelog = "https://jrsoftware.org/files/is6-whatsnew.htm";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ liberodark ];
     mainProgram = "iscc";
     platforms = wineWow64Packages.stable.meta.platforms;
   };
