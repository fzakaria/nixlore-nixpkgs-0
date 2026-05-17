From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] wike: 3.2.0 -> 3.2.1
Date: Sun, 17 May 2026 21:03:01 +0000
Message-ID: <521371.patch.1c8d8e9fe864@nixpkgs.nixlore.dev>
In-Reply-To: <521371@nixpkgs.nixlore.dev>
References: <521371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521371/commits/1c8d8e9fe8641e33eb41258f7f82707889cd1186
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/hugolabe/Wike/compare/3.2.0...3.2.1
---
 pkgs/by-name/wi/wike/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index 1abd26e597c7..2913b0c4ad39 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -20,14 +20,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wike";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = false; # built with meson
 
   src = fetchFromGitHub {
     owner = "hugolabe";
     repo = "Wike";
     tag = finalAttrs.version;
-    hash = "sha256-4J23dUK844ZYQp9LAvaQgN2cnGaPt7eWGOFSAe7WRH8=";
+    hash = "sha256-FD0XucAp5SMXTsp+FrsGNYcmatSWiD9U9lAHRB1Aj3k=";
   };
 
   nativeBuildInputs = [
