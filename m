From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] reticulated: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:35 +0000
Message-ID: <597230.patch.2a7361bb9581@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/2a7361bb958113e140750af4c0805993a41ce777
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulated/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reticulated/package.nix b/pkgs/by-name/re/reticulated/package.nix
index 134c0a9bb84d..c79ce369a02c 100644
--- a/pkgs/by-name/re/reticulated/package.nix
+++ b/pkgs/by-name/re/reticulated/package.nix
@@ -57,7 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Reticulum Network Stack Simulator";
     homepage = "https://github.com/RFnexus/reticulated";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "reticulated";
     platforms = lib.platforms.all;
   };
