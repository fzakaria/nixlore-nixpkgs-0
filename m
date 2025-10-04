From: "hetraeus" <fulmare90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isd: 0.5.1 -> 0.6.0
Date: Sat, 04 Oct 2025 17:54:05 +0000
Message-ID: <448585.patch.3bd8985869b2@nixpkgs.nixlore.dev>
In-Reply-To: <448585@nixpkgs.nixlore.dev>
References: <448585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448585/commits/3bd8985869b281b360c9938705c35205c6fd6ea0
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update the upstream repo owner, homepage and changelog page
---
 pkgs/by-name/is/isd/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/is/isd/package.nix b/pkgs/by-name/is/isd/package.nix
index b35865645939..4ff00480569a 100644
--- a/pkgs/by-name/is/isd/package.nix
+++ b/pkgs/by-name/is/isd/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "isd";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "isd-project";
+    owner = "kainctl";
     repo = "isd";
     tag = "v${version}";
-    hash = "sha256-z9lyPSiuUAwu5bmZlcHj5SV3mHtP+GXtuEeJzOr1c9A=";
+    hash = "sha256-0RBalvqa2EM7FsgR4CamqkbKrD5QCrz9stk4ijqZi1Q=";
   };
 
   build-system = with python3Packages; [
@@ -51,8 +51,8 @@ python3Packages.buildPythonApplication rec {
       units, auto-refreshing previews, smart `sudo` handling, and a fully
       customizable interface for power-users and newcomers alike.
     '';
-    homepage = "https://github.com/isd-project/isd";
-    changelog = "https://github.com/isd-project/isd/releases/tag/v${version}";
+    homepage = "https://github.com/kainctl/isd";
+    changelog = "https://github.com/kainctl/isd/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     mainProgram = "isd";
     maintainers = with lib.maintainers; [
