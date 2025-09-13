From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-docviewer-app: 3.1.2 -> 3.1.3
Date: Sat, 13 Sep 2025 21:17:13 +0000
Message-ID: <442739.patch.632a1e990f89@nixpkgs.nixlore.dev>
In-Reply-To: <442739@nixpkgs.nixlore.dev>
References: <442739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442739/commits/632a1e990f89e23840d08fbe31203cda3dd6ba6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/applications/lomiri-docviewer-app/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix
index 9194a75c1b22..46212787b8a4 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-docviewer-app";
-  version = "3.1.2";
+  version = "3.1.3";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/apps/lomiri-docviewer-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wtNVLSrBR60NSCRemc2ccj8poUicR7kZIb69hItzjLM=";
+    hash = "sha256-1urXLoya/ht7Ax0aqb0jQfyiJm6Z4sIKJn67MSwyNeo=";
   };
 
   postPatch = ''
