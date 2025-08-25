From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-hud: 19.10.1 -> 22.01.0
Date: Mon, 25 Aug 2025 21:49:41 +0000
Message-ID: <436906.patch.aa53437e1dbc@nixpkgs.nixlore.dev>
In-Reply-To: <436906@nixpkgs.nixlore.dev>
References: <436906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436906/commits/aa53437e1dbc555429aace67c1116c7e61cc7166
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasma-hud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasma-hud/package.nix b/pkgs/by-name/pl/plasma-hud/package.nix
index 078bda093c5b..e858264e9b94 100644
--- a/pkgs/by-name/pl/plasma-hud/package.nix
+++ b/pkgs/by-name/pl/plasma-hud/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "plasma-hud";
-  version = "19.10.1";
+  version = "22.01.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Zren";
     repo = "plasma-hud";
     rev = version;
-    hash = "sha256-1AQtgVlrmzBkim1kVZzTAwJHq0OH3YAPr6o5aUpgdKc=";
+    hash = "sha256-HEAvwQSROQtJAZdiDObu9qbpgJlkJdks2v95Xjh5520=";
   };
 
   nativeBuildInputs = [
