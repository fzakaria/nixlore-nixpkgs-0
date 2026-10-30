From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-menu-generator: 0.2.0-unstable-2026-08-21 -> 0.2.0-unstable-2026-10-29
Date: Fri, 30 Oct 2026 10:03:00 +0000
Message-ID: <580903.patch.4a3d93ce748e@nixpkgs.nixlore.dev>
In-Reply-To: <580903@nixpkgs.nixlore.dev>
References: <580903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580903/commits/4a3d93ce748e5ce355f657357183b88a0a61b985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-menu-generator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
index de63d79b23ff..1dcefc9d59b5 100644
--- a/pkgs/by-name/la/labwc-menu-generator/package.nix
+++ b/pkgs/by-name/la/labwc-menu-generator/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-menu-generator";
-  version = "0.2.0-unstable-2026-08-21";
+  version = "0.2.0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-menu-generator";
-    rev = "b31ae37532d77e638e27e8a3f3a4865ca5ccab71";
-    hash = "sha256-iKaHQdpYGG0gk9uWh2NPFhn/LEw6Bu1tgbvVqGZdWNA=";
+    rev = "b0a574016b7dd07bb9f07f9e94d20859bd472418";
+    hash = "sha256-bYAjYUAujyCjHhcczd7dE+Xfdrnw14Vh/ekgQ8PTs78=";
   };
 
   nativeBuildInputs = [
