From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faircamp: add maintainer niklaskorz
Date: Mon, 23 Nov 2026 19:21:55 +0000
Message-ID: <592227.patch.beaec94f79db@nixpkgs.nixlore.dev>
In-Reply-To: <592227@nixpkgs.nixlore.dev>
References: <592227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592227/commits/beaec94f79db1d71fda75a25a2b596ec338f477b
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faircamp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
index 727b5f904040..4e11d438c952 100644
--- a/pkgs/by-name/fa/faircamp/package.nix
+++ b/pkgs/by-name/fa/faircamp/package.nix
@@ -98,7 +98,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://faircamp.org/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      niklaskorz
+    ];
     platforms = lib.platforms.all;
   };
 })
