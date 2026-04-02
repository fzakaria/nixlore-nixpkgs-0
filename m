From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdgenie: 0.99.0-unstable-2026-03-07 -> 0.99.0-unstable-2026-04-16
Date: Thu, 02 Apr 2026 18:48:06 +0000
Message-ID: <506087.patch.e81bdfea984f@nixpkgs.nixlore.dev>
In-Reply-To: <506087@nixpkgs.nixlore.dev>
References: <506087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506087/commits/e81bdfea984f4e4d305ef22e5e3a684455ca9261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemdgenie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
index df077c5bb03b..92ff0ee58a2a 100644
--- a/pkgs/by-name/sy/systemdgenie/package.nix
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0-unstable-2026-03-07";
+  version = "0.99.0-unstable-2026-04-16";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "1905e25d93a2c5e9851fc9516f0f61dce1ac2812";
-    hash = "sha256-kkqJS1mqLgUlzW35SWQKTHJEcXz4SK0fL8rauwjFBd0=";
+    rev = "283973fcde1eeb457cd082af8004e099aa8b3b86";
+    hash = "sha256-QRbATmdJ78N2mGyt4XCVzQ3nKk0FlnTuYkoi3/XC9DY=";
   };
 
   strictDeps = true;
