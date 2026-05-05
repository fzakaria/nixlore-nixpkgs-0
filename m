From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instawow: 7.0.0 -> 7.0.0.post1
Date: Tue, 05 May 2026 23:29:23 +0000
Message-ID: <517062.patch.b991f9a3ba10@nixpkgs.nixlore.dev>
In-Reply-To: <517062@nixpkgs.nixlore.dev>
References: <517062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517062/commits/b991f9a3ba102577141ce33e9aa111b277e99854
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instawow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/instawow/package.nix b/pkgs/by-name/in/instawow/package.nix
index 1d86c27567d3..ad8daa18c329 100644
--- a/pkgs/by-name/in/instawow/package.nix
+++ b/pkgs/by-name/in/instawow/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "instawow";
-  version = "7.0.0";
+  version = "7.0.0.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "layday";
     repo = "instawow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dT1oiPX+id0g28I9I/WJS9G6hyeHHGx5mWvNKXX1Wus=";
+    hash = "sha256-z7O3BHi0OECHSJF6v1ran5ALWe9PU4DxPijuN7yQJ+Q=";
   };
 
   extras = [ ]; # Disable GUI, most dependencies are not packaged.
