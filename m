From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finalfrontier: fix version, use hash
Date: Sat, 15 Aug 2026 21:13:16 +0000
Message-ID: <553121.patch.257b5857b4a7@nixpkgs.nixlore.dev>
In-Reply-To: <553121@nixpkgs.nixlore.dev>
References: <553121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553121/commits/257b5857b4a7fea67dc7bedd67f0e20d3ec2367b
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalfrontier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/finalfrontier/package.nix b/pkgs/by-name/fi/finalfrontier/package.nix
index 986d9a9b114c..afca8bbf8b62 100644
--- a/pkgs/by-name/fi/finalfrontier/package.nix
+++ b/pkgs/by-name/fi/finalfrontier/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "finalfrontier";
-  version = "unstable-2022-01-06";
+  version = "0.9.4-unstable-2022-01-06";
 
   src = fetchFromGitHub {
     owner = "finalfusion";
     repo = "finalfrontier";
     rev = "2461fb1dde13b73039926aa66606e470907a1b59";
-    sha256 = "sha256-bnRzXIYairlBjv2JxU16UXYc5BB3VeKZNiJ4+XDzub4=";
+    hash = "sha256-bnRzXIYairlBjv2JxU16UXYc5BB3VeKZNiJ4+XDzub4=";
   };
 
   cargoHash = "sha256-AQiXRKOXV7kXiu9GbtPE0Rddy93t1Y5tuJmww4xFSaU=";
