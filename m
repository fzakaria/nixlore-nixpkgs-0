From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2026-11-21 -> 0-unstable-2026-11-28
Date: Sat, 05 Dec 2026 04:57:22 +0000
Message-ID: <597801.patch.36785372680c@nixpkgs.nixlore.dev>
In-Reply-To: <597801@nixpkgs.nixlore.dev>
References: <597801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597801/commits/36785372680ca869a1a24ba8dee4495569adb84d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index 9ea639634953..4dd3512f020d 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2026-11-21";
+  version = "0-unstable-2026-11-28";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "9ee15bc3f2d6461bdf2d7830c4544c71f300c341";
-    hash = "sha256-QSjXpVpJ1yiuVUuo92rgjYjQ4UMZicbkUdtNl9eohQk=";
+    rev = "3db867bb543dc19a334e77736873a3010e7ffa97";
+    hash = "sha256-RwR3lZ1/oBuFWMUwV9zv9fJGOI9cMmb1YHXAeXPfQ+4=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
