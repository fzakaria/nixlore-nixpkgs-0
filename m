From: "Socks!" <jjones213067@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update package.nix
Date: Mon, 18 May 2026 06:10:20 +0000
Message-ID: <521456.patch.b8cd8af78068@nixpkgs.nixlore.dev>
In-Reply-To: <521456@nixpkgs.nixlore.dev>
References: <521456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521456/commits/b8cd8af78068b0633ad65ce2d35c3d7af1fe5b2a
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
index 80373143e5d2..682a02ec9785 100644
--- a/pkgs/by-name/gr/greenlight/package.nix
+++ b/pkgs/by-name/gr/greenlight/package.nix
@@ -26,7 +26,6 @@ appimageTools.wrapType2 rec {
     downloadPage = "https://github.com/unknownskl/greenlight/releases";
     license = lib.licenses.mit;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ foxtrottt ];
     platforms = [ "x86_64-linux" ];
     mainProgram = pname;
   };
