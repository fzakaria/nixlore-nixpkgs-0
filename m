From: "stamnostomp" <stamno@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] proton-vpn-daemon: 0.13.6 -> 0.13.8
Date: Thu, 10 Sep 2026 19:31:49 +0000
Message-ID: <561981.patch.039c9d884846@nixpkgs.nixlore.dev>
In-Reply-To: <561981@nixpkgs.nixlore.dev>
References: <561981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561981/commits/039c9d884846d0629ac6106786d19042d4d8703e
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ProtonVPN/python-proton-vpn-daemon/blob/stable/versions.yml

Assisted-by: opencode big-pickle
---
 pkgs/development/python-modules/proton-vpn-daemon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index eeee850659eb..85547f38d4fe 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "proton-vpn-daemon";
-  version = "0.13.6";
+  version = "0.13.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-daemon";
     tag = "v${version}";
-    hash = "sha256-HlRxTBLiuboKvMTL3NgX7i/fMBvJqIB4O12tJX1Lv9U=";
+    hash = "sha256-0aHY0aYgEf2OWGcH8ugJSH7viJ9zdf/wTgeb5nkxj6g=";
   };
 
   build-system = [
