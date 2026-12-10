From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] vimPlugins.astrocore: 4.0.0 -> 4.0.1
Date: Thu, 10 Dec 2026 10:51:32 +0000
Message-ID: <600281.patch.41758f43e6cb@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/41758f43e6cbdbce152b1a66a12163d4b9831bd4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AstroNvim/astrocore/releases/tag/v4.0.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 66af9b85e3f0..0305b8df296c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1079,12 +1079,12 @@ final: prev: {
 
   astrocore = buildVimPlugin {
     pname = "astrocore";
-    version = "4.0.0";
+    version = "4.0.1";
     src = fetchFromGitHub {
       owner = "AstroNvim";
       repo = "astrocore";
-      tag = "v4.0.0";
-      hash = "sha256-yAN6+gB4xwKnzqRZ6dsyXYM+wiiReOtyxgQ45T9AYw0=";
+      tag = "v4.0.1";
+      hash = "sha256-p62VQeReyPM2nqZ78yuCPVdDGcS2N4a3tUDyOdC3xb4=";
     };
     meta.homepage = "https://github.com/AstroNvim/astrocore/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
