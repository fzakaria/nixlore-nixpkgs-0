From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bluesky-pds: add isabelroses to maintainers
Date: Wed, 20 Aug 2025 21:32:46 +0000
Message-ID: <435404.patch.ac03d347d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <435404@nixpkgs.nixlore.dev>
References: <435404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435404/commits/ac03d347d7ed069c5696c9b7c0a78e79f01f9c05
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesky-pds/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index ceac01fd96fb..f63fa4f82850 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -91,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = with lib.maintainers; [ t4ccer ];
+    maintainers = with lib.maintainers; [
+      t4ccer
+      isabelroses
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "pds";
   };
