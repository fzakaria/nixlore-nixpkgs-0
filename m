From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guitarix: 0.46.0 -> 0.47.0
Date: Sun, 14 Dec 2025 23:15:02 +0000
Message-ID: <470869.patch.da702013d62b@nixpkgs.nixlore.dev>
In-Reply-To: <470869@nixpkgs.nixlore.dev>
References: <470869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470869/commits/da702013d62bef3c7ace8a154b4cd9586ff94758
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/guitarix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
index de9da8bf57e7..2113da71e7c7 100644
--- a/pkgs/applications/audio/guitarix/default.nix
+++ b/pkgs/applications/audio/guitarix/default.nix
@@ -44,14 +44,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guitarix";
-  version = "0.46.0";
+  version = "0.47.0";
 
   src = fetchFromGitHub {
     owner = "brummer10";
     repo = "guitarix";
     rev = "V${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-AftC6fQEDzG/3C/83YbK/++bRgP7vPD0E2X6KEWpowc=";
+    hash = "sha256-YQqcpdehfC9UE1OowC1/YUw2eWgbLWMbAJ3V5tVmtiU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/trunk";
