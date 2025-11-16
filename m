From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracula-theme: 4.0.0-unstable-2025-11-02 -> 4.0.0-unstable-2025-11-11
Date: Sun, 16 Nov 2025 22:02:11 +0000
Message-ID: <462395.patch.2897722db77f@nixpkgs.nixlore.dev>
In-Reply-To: <462395@nixpkgs.nixlore.dev>
References: <462395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462395/commits/2897722db77f58702095dcec30d465358075de25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dracula-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
index 19040fc4048f..2f7d4fb39e6d 100644
--- a/pkgs/by-name/dr/dracula-theme/package.nix
+++ b/pkgs/by-name/dr/dracula-theme/package.nix
@@ -8,7 +8,7 @@
 
 let
   themeName = "Dracula";
-  version = "4.0.0-unstable-2025-11-02";
+  version = "4.0.0-unstable-2025-11-11";
 in
 stdenvNoCC.mkDerivation {
   pname = "dracula-theme";
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "dracula";
     repo = "gtk";
-    rev = "79095df59b255996611fdc84d75bf06253f152ce";
-    hash = "sha256-NMcm5fn4P5K5OueS3sdBXX6QMMqzVAOdPHNDMb+lqh8=";
+    rev = "4d8e487dd47ad388b0bd1d9b019a8b70b72f4f78";
+    hash = "sha256-ZE1P883H1o0Gq+3a0w/eRkYajz7GQfjl1BX9Q67hfuE=";
   };
 
   propagatedUserEnvPkgs = [
