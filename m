From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] warp-terminal: remove emilytrau as maintainer
Date: Thu, 28 Aug 2025 15:42:00 +0000
Message-ID: <437952.patch.deb310ca46eb@nixpkgs.nixlore.dev>
In-Reply-To: <437952@nixpkgs.nixlore.dev>
References: <437952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437952/commits/deb310ca46eb3451e046c9692f5acd42f08d2e87
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fb58c5db64e4452e0b83f1843ad5c8b205c2f2c)
---
 pkgs/by-name/wa/warp-terminal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 0557ca734963..849fb26e59fa 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -112,7 +112,6 @@ let
     license = licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [
-      emilytrau
       imadnyc
       FlameFlag
       johnrtitor
