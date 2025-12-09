From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nps: add mdaniels5757 as co-maintainer
Date: Tue, 09 Dec 2025 16:11:49 +0000
Message-ID: <469328.patch.3f2cfaf8b66b@nixpkgs.nixlore.dev>
In-Reply-To: <469328@nixpkgs.nixlore.dev>
References: <469328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469328/commits/3f2cfaf8b66b0ec97828954b15c6285b07ae7861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed4ff714ad78dd2a41402e944d5b45e09cf0a973)
---
 pkgs/by-name/np/nps/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
index 6b8b7f0a3579..60d1a09a52fd 100644
--- a/pkgs/by-name/np/nps/package.nix
+++ b/pkgs/by-name/np/nps/package.nix
@@ -38,7 +38,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/OleMussmann/nps";
     license = lib.licenses.mit;
     mainProgram = "nps";
-    maintainers = with lib.maintainers; [ olemussmann ];
+    maintainers = with lib.maintainers; [
+      mdaniels5757
+      olemussmann
+    ];
     platforms = lib.platforms.all;
   };
 }
