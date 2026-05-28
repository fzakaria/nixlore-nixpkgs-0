From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: drop imadnyc from maintainers
Date: Thu, 28 May 2026 19:36:10 +0000
Message-ID: <525324.patch.be358e5890cc@nixpkgs.nixlore.dev>
In-Reply-To: <525324@nixpkgs.nixlore.dev>
References: <525324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525324/commits/be358e5890cce3031bb7ab850d226069cead02ec
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 04fa9935dbf8..528ba9110ff8 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -125,7 +125,6 @@ let
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
-      imadnyc
       FlameFlag
       johnrtitor
       logger
