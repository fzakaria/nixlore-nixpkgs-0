From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isle-portable: 0-unstable-2025-09-12 -> 0-unstable-2025-09-13
Date: Tue, 23 Sep 2025 22:14:53 +0000
Message-ID: <445651.patch.5ce22d4fd488@nixpkgs.nixlore.dev>
In-Reply-To: <445651@nixpkgs.nixlore.dev>
References: <445651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445651/commits/5ce22d4fd488b332e473884678e0da2238b9d60a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 4e954f7018bf..ec4f768f4ad4 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -29,13 +29,13 @@
 stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   name = "isle-portable";
-  version = "0-unstable-2025-09-12";
+  version = "0-unstable-2025-09-13";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "isle-portable";
-    rev = "ec3c770c61a717e8da1006beeda384533e235f8c";
-    hash = "sha256-XzPHthUYSDj9gleq0Tnhe79xIU2X57ZqMzND53q8+sI=";
+    rev = "7eb16922908f69af9ab4451e8037b9f5ef4c01d2";
+    hash = "sha256-Z0CcUJCIvwioEpTOYRQFp5bYUBwlI9oKuj6/jxCMhw4=";
     fetchSubmodules = true;
   };
 
