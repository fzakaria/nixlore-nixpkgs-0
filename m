From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonvpn-gui: 4.14.0 -> 4.14.1
Date: Mon, 09 Feb 2026 12:41:23 +0000
Message-ID: <488716.patch.562d16cf2c52@nixpkgs.nixlore.dev>
In-Reply-To: <488716@nixpkgs.nixlore.dev>
References: <488716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488716/commits/562d16cf2c52cb73a4eda1ea5af053fb796598b1
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/ProtonVPN/proton-vpn-gtk-app/compare/v4.14.0...v4.14.1#diff-79b1b3a694edc6f725989281d9fb2855292949bdd367d46c543d917a21ce07b4
---
 pkgs/by-name/pr/protonvpn-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protonvpn-gui/package.nix b/pkgs/by-name/pr/protonvpn-gui/package.nix
index 4887851de5ba..b7e23c4ddf9e 100644
--- a/pkgs/by-name/pr/protonvpn-gui/package.nix
+++ b/pkgs/by-name/pr/protonvpn-gui/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "protonvpn-gui";
-  version = "4.14.0";
+  version = "4.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zmtx7lua1VsjRjtGYlkuT+u2rCJt7RQk8JRgVrLWVaM=";
+    hash = "sha256-0VshVHhJlxMb31L/gF3ujvGnsH6IMtMGwdvEpdXDwiQ=";
   };
 
   nativeBuildInputs = [
