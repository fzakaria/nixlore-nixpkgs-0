From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2026-01-25 -> 0-unstable-2026-02-01
Date: Wed, 04 Feb 2026 18:12:23 +0000
Message-ID: <487001.patch.a9539d097a1f@nixpkgs.nixlore.dev>
In-Reply-To: <487001@nixpkgs.nixlore.dev>
References: <487001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487001/commits/a9539d097a1f688ac0dd39c2a904ff86260a336f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index 0aa162ce2756..788423c946d3 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2026-01-25";
+  version = "0-unstable-2026-02-01";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "597fcb482ef48a7f7a68736ea37b0badeecbb3c7";
-    hash = "sha256-J+ZtneHb7hXZ1W7vt+5MSYS1P466tUVjH7zKMzn284Y=";
+    rev = "3abe5301227e554321a6ea3145d26693864aa7f4";
+    hash = "sha256-r8D/xBi/mYPSQhGk+iTBJblwqovPy976MqZqXV/+fg0=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
