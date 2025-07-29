From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] muon: switch from rev to tag
Date: Tue, 29 Jul 2025 15:21:33 +0000
Message-ID: <429392.patch.2c10759abd97@nixpkgs.nixlore.dev>
In-Reply-To: <429392@nixpkgs.nixlore.dev>
References: <429392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429392/commits/2c10759abd97f5138a1290c7abc80fade066e67b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mu/muon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index 0914a795160c..92fe65a060a1 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "muon-src";
     owner = "~lattis";
     repo = "muon";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-xTdyqK8t741raMhjjJBMbWnAorLMMdZ02TeMXK7O+Yw=";
   };
 
