From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eduvpn-client: 4.5.1 -> 4.6.0
Date: Fri, 14 Nov 2025 09:15:15 +0000
Message-ID: <461516.patch.146841d64b26@nixpkgs.nixlore.dev>
In-Reply-To: <461516@nixpkgs.nixlore.dev>
References: <461516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461516/commits/146841d64b26ae7597f50e95a124e8e7657f9976
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/eduVPN/linux-app/releases/tag/4.6.0
---
 pkgs/by-name/ed/eduvpn-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index 1835fc14751b..798880cf9a35 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "eduvpn-client";
-  version = "4.5.1";
+  version = "4.6.0";
   format = "pyproject";
 
   src = fetchFromGitea {
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
     owner = "eduVPN";
     repo = "linux-app";
     rev = version;
-    hash = "sha256-lDmPDM3BEiZ97m8jEtYrpmVrk0D7x01iKxOe/09T0zY=";
+    hash = "sha256-oI/hc1XAddXGtwaLY6+zFoshs82lDTRESF4+xUmi+jc=";
   };
 
   nativeBuildInputs = [
