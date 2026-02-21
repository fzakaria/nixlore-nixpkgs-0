From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] heroic-unwrapped.legendary: 0.20.39 -> 0.20.41
Date: Sat, 21 Feb 2026 21:20:13 +0000
Message-ID: <492867.patch.1f86e48e5eac@nixpkgs.nixlore.dev>
In-Reply-To: <492867@nixpkgs.nixlore.dev>
References: <492867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492867/commits/1f86e48e5eac9740b6c3a9ba366d066f10ced987
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic-unwrapped/legendary.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/legendary.nix b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
index ff6cd195c5d6..74ef51656de5 100644
--- a/pkgs/by-name/he/heroic-unwrapped/legendary.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
@@ -4,20 +4,17 @@
   fetchFromGitHub,
   python3Packages,
 }:
-let
-  version = "0.20.39";
-in
-python3Packages.buildPythonApplication {
-  inherit version;
+
+python3Packages.buildPythonApplication rec {
   pname = "legendary-heroic";
-  format = "pyproject";
+  version = "0.20.41";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    inherit version;
     owner = "Heroic-Games-Launcher";
     repo = "legendary";
     tag = version;
-    hash = "sha256-2+9MRbwugBlBdZQQo6BUcLmwCqVdTAv9CZ+sPu5VAxY=";
+    hash = "sha256-zX5Lyj8IDHETFyEpUaFnGaYZVs1hDy9rtwab1+rNlrw=";
   };
 
   build-system = with python3Packages; [
