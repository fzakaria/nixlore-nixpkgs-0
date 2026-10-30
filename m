From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geteduroam-cli: 0.15 -> 0.16
Date: Fri, 30 Oct 2026 21:08:56 +0000
Message-ID: <581136.patch.3425be3c9c73@nixpkgs.nixlore.dev>
In-Reply-To: <581136@nixpkgs.nixlore.dev>
References: <581136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581136/commits/3425be3c9c738375e4bf4266a29b65e8a81d3bc2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/geteduroam/linux-app/releases/tag/0.16
---
 pkgs/by-name/ge/geteduroam-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geteduroam-cli/package.nix b/pkgs/by-name/ge/geteduroam-cli/package.nix
index d0bbdbc97ee7..df2010e85a13 100644
--- a/pkgs/by-name/ge/geteduroam-cli/package.nix
+++ b/pkgs/by-name/ge/geteduroam-cli/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "geteduroam-cli";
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
