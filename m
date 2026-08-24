From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] songrec: change rev to tag
Date: Mon, 24 Aug 2026 13:45:20 +0000
Message-ID: <556073.patch.547a8605d306@nixpkgs.nixlore.dev>
In-Reply-To: <556073@nixpkgs.nixlore.dev>
References: <556073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556073/commits/547a8605d30637ba52a30ffe6d9f052f861dd38f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79ab0268148f63a9077ce85889ba1ef994725f2e)
---
 pkgs/by-name/so/songrec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/songrec/package.nix b/pkgs/by-name/so/songrec/package.nix
index 98ff53d6dc14..c53227fb1077 100644
--- a/pkgs/by-name/so/songrec/package.nix
+++ b/pkgs/by-name/so/songrec/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "marin-m";
     repo = "songrec";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-lCwFMBQ6IimNtXYMfTnFOpwOO2qbwijOEZ+oMsQKAP0=";
   };
 
