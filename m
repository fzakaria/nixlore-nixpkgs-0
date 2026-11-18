From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yices: 2.7.0 -> 2.8.0
Date: Wed, 18 Nov 2026 15:20:36 +0000
Message-ID: <589957.patch.418bbaf19784@nixpkgs.nixlore.dev>
In-Reply-To: <589957@nixpkgs.nixlore.dev>
References: <589957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589957/commits/418bbaf19784b45e814fd92d7b538d509571d6a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yi/yices/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yi/yices/package.nix b/pkgs/by-name/yi/yices/package.nix
index 0104fea519ed..df91cdec3172 100644
--- a/pkgs/by-name/yi/yices/package.nix
+++ b/pkgs/by-name/yi/yices/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yices";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "SRI-CSL";
     repo = "yices2";
     tag = "yices-${finalAttrs.version}";
-    hash = "sha256-siyepgxqKWRyO4+SB95lmhJ98iDubk0R0ErEJdSsM8o=";
+    hash = "sha256-HEsLe/7tXzidBx/1Dfj6uZbu6jZWO7RMB26oMA19iuI=";
   };
 
   postPatch = ''
