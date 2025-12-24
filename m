From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setserial: add meta.mainProgram
Date: Wed, 24 Dec 2025 09:45:53 +0000
Message-ID: <473818.patch.2d232461815f@nixpkgs.nixlore.dev>
In-Reply-To: <473818@nixpkgs.nixlore.dev>
References: <473818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473818/commits/2d232461815f2bccdf2605e68932c68604d0fec8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 755c449eae831cf7075fa21ccfa5d39c3b8f919e)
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
