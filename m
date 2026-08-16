From: "ReBiz" <70316178+rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-desktop: 3.0.47 -> 3.0.53
Date: Sun, 16 Aug 2026 10:45:29 +0000
Message-ID: <553281.patch.5640bd352612@nixpkgs.nixlore.dev>
In-Reply-To: <553281@nixpkgs.nixlore.dev>
References: <553281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553281/commits/5640bd3526126e6b7d4e835f84ae5bbbd58ff2ab
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 0446fc650324..b00dc67061a8 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -14,7 +14,7 @@
 }:
 let
   packageName = "filen-desktop";
-  packageVersion = "3.0.47";
+  packageVersion = "3.0.53";
   desktopName = "Filen Desktop";
   appName = "Filen";
 
@@ -46,7 +46,7 @@ buildNpmPackage {
     owner = "FilenCloudDienste";
     repo = packageName;
     rev = "v${packageVersion}";
-    hash = "sha256-WS9JqErfsRtt6zF+LrKkpiscJ25MRXmRxmIm3GH6xf0=";
+    hash = "sha256-uWh9/HOqSlin5kgVErLjRMHBZFY+eNxkKDKk4/AGUdg=";
   };
 
   npmDepsHash = "sha256-+Ul2z6faZvAeCHq35janVTUNoqTQ5JNDeLbCV220nFU=";
