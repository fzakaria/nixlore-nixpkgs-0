From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goose-desktop: 1.60.2 -> 1.61.1
Date: Wed, 02 Dec 2026 09:46:49 +0000
Message-ID: <596523.patch.2d033f604fc8@nixpkgs.nixlore.dev>
In-Reply-To: <596523@nixpkgs.nixlore.dev>
References: <596523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596523/commits/2d033f604fc849454a793094bf660330d587544d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/aaif-goose/goose/releases/tag/v1.61.1
Diff: https://github.com/aaif-goose/goose/compare/v1.60.2...v1.61.1
---
 pkgs/by-name/go/goose-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index ba83608686a1..cec172c329eb 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-S2dKhUPfXcxqP79OMbgLw7vEutDSxp0K0eC3MX3fcZA=";
+    hash = "sha256-114Qev05fu6a1ne5XgBMqhrkDgGD9lCcvbW2IbFQ5ms=";
   };
 
   strictDeps = true;
