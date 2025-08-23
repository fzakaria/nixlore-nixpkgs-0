From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] warp-terminal: remove emilytrau as maintainer
Date: Sat, 23 Aug 2025 16:47:06 +0000
Message-ID: <436238.patch.f07e8a9da07d@nixpkgs.nixlore.dev>
In-Reply-To: <436238@nixpkgs.nixlore.dev>
References: <436238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436238/commits/f07e8a9da07d615ee497999b46b2083f05e94cf5
X-GitHub-Login: 4evy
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
