From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt: remove unused pcre dependency
Date: Fri, 01 Aug 2025 06:46:36 +0000
Message-ID: <430040.patch.dbccec497bd3@nixpkgs.nixlore.dev>
In-Reply-To: <430040@nixpkgs.nixlore.dev>
References: <430040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430040/commits/dbccec497bd344f68cf6e2835e03964d37427f16
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index e88e45afdbf3..dc685f5f5d39 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -16,7 +16,6 @@
   graphicsmagick,
   glew,
   openssl,
-  pcre,
   harfbuzz,
   icu,
 }:
@@ -52,7 +51,6 @@ let
         graphicsmagick
         glew
         openssl
-        pcre
         harfbuzz
         icu
       ];
