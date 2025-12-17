From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setserial: add meta.mainProgram
Date: Wed, 17 Dec 2025 10:26:59 +0000
Message-ID: <471622.patch.755c449eae83@nixpkgs.nixlore.dev>
In-Reply-To: <471622@nixpkgs.nixlore.dev>
References: <471622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471622/commits/755c449eae831cf7075fa21ccfa5d39c3b8f919e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setserial/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
index fa873f457a5a..ecc662f2ab93 100644
--- a/pkgs/by-name/se/setserial/package.nix
+++ b/pkgs/by-name/se/setserial/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
     homepage = "https://setserial.sourceforge.net";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
+    mainProgram = "setserial";
     maintainers = [ lib.maintainers.mmlb ];
   };
 }
