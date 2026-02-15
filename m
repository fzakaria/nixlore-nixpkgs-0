From: "WoutFontaine" <WoutFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] treefmt: format
Date: Sun, 15 Feb 2026 02:53:18 +0000
Message-ID: <490554.patch.de1be46c363d@nixpkgs.nixlore.dev>
In-Reply-To: <490554@nixpkgs.nixlore.dev>
References: <490554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490554/commits/de1be46c363d1fc9d2b9110fa9df271c49a58d37
X-GitHub-Login: WoutFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
index 82d6680bc26c..23c4b4909df3 100644
--- a/pkgs/by-name/fl/fluxer-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -23,6 +23,6 @@ appimageTools.wrapType2 {
     license = licenses.agpl3Only;
     platforms = platforms.linux;
     mainProgram = "fluxer-bin";
-    maintainers = with maintainers; [ ];
+    maintainers = [ ];
   };
 }
