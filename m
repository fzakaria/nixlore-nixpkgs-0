From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geteduroam: 0.15 -> 0.16
Date: Fri, 30 Oct 2026 21:08:55 +0000
Message-ID: <581136.patch.1ac07b27baa9@nixpkgs.nixlore.dev>
In-Reply-To: <581136@nixpkgs.nixlore.dev>
References: <581136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581136/commits/1ac07b27baa994747038f6e05220debc2ff46a6f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geteduroam/linux-app/compare/0.15...0.16

Changelog: https://github.com/geteduroam/linux-app/releases/tag/0.16
---
 pkgs/by-name/ge/geteduroam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
index 8079e7464f4c..2f1fc75d3274 100644
--- a/pkgs/by-name/ge/geteduroam/package.nix
+++ b/pkgs/by-name/ge/geteduroam/package.nix
@@ -17,13 +17,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "geteduroam";
-  version = "0.15";
+  version = "0.16";
 
   src = fetchFromGitHub {
     owner = "geteduroam";
     repo = "linux-app";
     tag = finalAttrs.version;
-    hash = "sha256-j9sLlVglQbrGuFAh0gkxS2/4HR2YpBNxCsVWBQpPNag=";
+    hash = "sha256-i0bmiKsaXnzoZKZjCbKjPgq8RvtkSReRrozEgGObwZk=";
   };
 
   vendorHash = "sha256-HYJ71pk1a8EaPycmbHmMnQeb42dt7M9NvK/1GYhZE0c=";
