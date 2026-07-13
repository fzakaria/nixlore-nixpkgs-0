From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openusage: add Br1ght0ne to maintainers
Date: Mon, 13 Jul 2026 02:10:45 +0000
Message-ID: <541284.patch.84023071070a@nixpkgs.nixlore.dev>
In-Reply-To: <541284@nixpkgs.nixlore.dev>
References: <541284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541284/commits/84023071070a5dc3181ae7ac288870327d44c2f1
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openusage/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openusage/package.nix b/pkgs/by-name/op/openusage/package.nix
index b5eed30695af..7db3f84249e2 100644
--- a/pkgs/by-name/op/openusage/package.nix
+++ b/pkgs/by-name/op/openusage/package.nix
@@ -43,7 +43,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ myzel394 ];
+    maintainers = with lib.maintainers; [
+      myzel394
+      Br1ght0ne
+    ];
     mainProgram = "openusage";
   };
 })
