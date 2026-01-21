From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ringracers: add maintainer iedame
Date: Wed, 21 Jan 2026 21:55:22 +0000
Message-ID: <482436.patch.4d9a5221c865@nixpkgs.nixlore.dev>
In-Reply-To: <482436@nixpkgs.nixlore.dev>
References: <482436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482436/commits/4d9a5221c86576b44fe3361cda4ca4610abb56a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4f0d71815c26a7b9c7da07e84ecb03ee28e0d64)
---
 pkgs/by-name/ri/ringracers/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
index 9b42418ae36a..a5d6ea698c7e 100644
--- a/pkgs/by-name/ri/ringracers/package.nix
+++ b/pkgs/by-name/ri/ringracers/package.nix
@@ -114,7 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://kartkrew.org";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ donovanglover ];
+    maintainers = with lib.maintainers; [
+      donovanglover
+      iedame
+    ];
     mainProgram = "ringracers";
   };
 })
