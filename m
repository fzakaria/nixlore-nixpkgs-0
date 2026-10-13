From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hass-client: 1.3.1 -> 1.4.1
Date: Tue, 13 Oct 2026 21:14:06 +0000
Message-ID: <573773.patch.df459c7d8321@nixpkgs.nixlore.dev>
In-Reply-To: <573773@nixpkgs.nixlore.dev>
References: <573773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573773/commits/df459c7d83210a44b62f4ef49bc19e6417380d15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-client/default.nix b/pkgs/development/python-modules/hass-client/default.nix
index ce05119af4c2..222d06165269 100644
--- a/pkgs/development/python-modules/hass-client/default.nix
+++ b/pkgs/development/python-modules/hass-client/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hass-client";
-  version = "1.3.1";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "python-hass-client";
     tag = finalAttrs.version;
-    hash = "sha256-WpsdvwRICAllrmpuhOUEAPq2kdtcKK/XgE+0+PY+lUo=";
+    hash = "sha256-iZ3ZRNQJBhiewW1KYSVaHZjpH3ou+0o1HV2wlnhQeio=";
   };
 
   nativeBuildInputs = [
