From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: remove emilytrau as maintainer
Date: Mon, 11 Aug 2025 18:35:19 +0000
Message-ID: <432893.patch.8fb58c5db64e@nixpkgs.nixlore.dev>
In-Reply-To: <432893@nixpkgs.nixlore.dev>
References: <432893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432893/commits/8fb58c5db64e4452e0b83f1843ad5c8b205c2f2c
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 4af5fe0bfdd9..eb285201edef 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -112,7 +112,6 @@ let
     license = licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [
-      emilytrau
       imadnyc
       donteatoreo
       johnrtitor
