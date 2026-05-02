From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.fickling: 0.1.12 -> 0.1.13
Date: Sat, 02 May 2026 12:15:04 +0000
Message-ID: <515858.patch.21a8f9e56ecc@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/21a8f9e56ecce73f5afde27ecd6e144b3246822c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fickling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fickling/default.nix b/pkgs/development/python-modules/fickling/default.nix
index 9a6ff3459971..a99c372deede 100644
--- a/pkgs/development/python-modules/fickling/default.nix
+++ b/pkgs/development/python-modules/fickling/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fickling";
-  version = "0.1.12";
+  version = "0.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "fickling";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7wbQdInnKFnI76UNmF1/qwFO+2pFt9BXGPnrzHK8rYI=";
+    hash = "sha256-KpX/QIWg8/MBYMWlEtu67kl5TUzi+JwAHcJ8OkB1w+g=";
   };
 
   build-system = [
