From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pantheon.pantheon-wayland: 1.0.0 -> 1.1.0
Date: Fri, 05 Dec 2025 13:12:26 +0000
Message-ID: <468097.patch.12fd38866e35@nixpkgs.nixlore.dev>
In-Reply-To: <468097@nixpkgs.nixlore.dev>
References: <468097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468097/commits/12fd38866e35a11860db69e59fb97912be356526
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/pantheon-wayland/compare/1.0.0...1.1.0
---
 pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix b/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
index d83a0bb595d6..bf137967e14d 100644
--- a/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
+++ b/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pantheon-wayland";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "pantheon-wayland";
     rev = finalAttrs.version;
-    hash = "sha256-UKGgz3G960dPmcDaFwLjDy55x+mDPdQQv2Ejs7BujLg=";
+    hash = "sha256-Wfulo/fXsb51ShT7E2wTg56TULAK1chB59L/ggGh2EY=";
   };
 
   outputs = [
