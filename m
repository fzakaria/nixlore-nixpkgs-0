From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pro-office-calculator: add maintainer iedame
Date: Fri, 17 Oct 2025 18:20:22 +0000
Message-ID: <453003.patch.139b686affb9@nixpkgs.nixlore.dev>
In-Reply-To: <453003@nixpkgs.nixlore.dev>
References: <453003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453003/commits/139b686affb90d7bb873cfbf01e6b040e5cf58c0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pro-office-calculator/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pro-office-calculator/package.nix b/pkgs/by-name/pr/pro-office-calculator/package.nix
index 05e5f044009a..d423abb0238b 100644
--- a/pkgs/by-name/pr/pro-office-calculator/package.nix
+++ b/pkgs/by-name/pr/pro-office-calculator/package.nix
@@ -32,7 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Completely normal office calculator";
     mainProgram = "procalc";
     homepage = "https://proofficecalculator.com/";
-    maintainers = with lib.maintainers; [ pmiddend ];
+    maintainers = with lib.maintainers; [
+      pmiddend
+      iedame
+    ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
   };
