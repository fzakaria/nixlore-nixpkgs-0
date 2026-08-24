From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sickgear: 3.36.0 -> 3.36.2
Date: Mon, 24 Aug 2026 19:07:36 +0000
Message-ID: <556160.patch.3daec56bc511@nixpkgs.nixlore.dev>
In-Reply-To: <556160@nixpkgs.nixlore.dev>
References: <556160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556160/commits/3daec56bc511378f31b240dc1ec0648586fef5f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sickgear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sickgear/package.nix b/pkgs/by-name/si/sickgear/package.nix
index 8a562f604653..379e98ed34ec 100644
--- a/pkgs/by-name/si/sickgear/package.nix
+++ b/pkgs/by-name/si/sickgear/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sickgear";
-  version = "3.36.0";
+  version = "3.36.2";
 
   src = fetchFromGitHub {
     owner = "SickGear";
     repo = "SickGear";
     tag = "release_${finalAttrs.version}";
-    hash = "sha256-+ih4UHgoyZpg9kpl3ldzaFLzd0UJ6YDrXAhV36jr+hA=";
+    hash = "sha256-XLdqIpVC0dyVVmszYuAhXrj0A0HYc5YZ2c8d14M35nk=";
   };
 
   dontBuild = true;
