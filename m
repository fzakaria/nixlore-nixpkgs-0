From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtatsu: 1.0.5 -> 1.1.0
Date: Thu, 05 Nov 2026 07:50:34 +0000
Message-ID: <583503.patch.6d948d54da57@nixpkgs.nixlore.dev>
In-Reply-To: <583503@nixpkgs.nixlore.dev>
References: <583503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583503/commits/6d948d54da571bea2bbaa668a5f460e886c2a4eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtatsu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
index afaf472b87cf..68f8ff9e898e 100644
--- a/pkgs/by-name/li/libtatsu/package.nix
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtatsu";
-  version = "1.0.5";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libtatsu";
     tag = finalAttrs.version;
-    hash = "sha256-vf4xBTTGDJCTj4TMLOhojjAfzSbkx+ogGBnf+UeumG0=";
+    hash = "sha256-dGQnkXBA57ZtWBb86MDAPjMtcRQHrpmjZ/+VrNyRomc=";
   };
 
   preAutoreconf = ''
