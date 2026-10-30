From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] whisparr_2: add connor-grady as maintainer
Date: Fri, 30 Oct 2026 01:32:25 +0000
Message-ID: <580770.patch.fb9d31654421@nixpkgs.nixlore.dev>
In-Reply-To: <580770@nixpkgs.nixlore.dev>
References: <580770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580770/commits/fb9d31654421bf40045b3a5012b1765137ac4fb5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
index 595f53c29f6a..01fad5f9f68b 100644
--- a/pkgs/by-name/wh/whisparr_2/package.nix
+++ b/pkgs/by-name/wh/whisparr_2/package.nix
@@ -92,6 +92,6 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "Whisparr";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ connor-grady ];
   };
 }
