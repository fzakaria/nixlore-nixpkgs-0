From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcentral: unmaintain
Date: Fri, 07 Aug 2026 19:39:29 +0000
Message-ID: <550292.patch.7fffa095da9f@nixpkgs.nixlore.dev>
In-Reply-To: <550292@nixpkgs.nixlore.dev>
References: <550292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550292/commits/7fffa095da9fdb0d7a7dc4caccd138f173b37359
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any portable Windows machines anymore that need this kind
of tooling for (remote) maintenance.
---
 pkgs/by-name/me/meshcentral/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
index 568b41107e93..f93385261129 100644
--- a/pkgs/by-name/me/meshcentral/package.nix
+++ b/pkgs/by-name/me/meshcentral/package.nix
@@ -46,7 +46,7 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Computer management web app";
     homepage = "https://meshcentral.com/";
-    maintainers = with lib.maintainers; [ ma27 ];
+    maintainers = [ ];
     license = lib.licenses.asl20;
     mainProgram = "meshcentral";
   };
