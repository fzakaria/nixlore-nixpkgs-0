From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.exllamav3: 1.6.2 -> 1.6.6
Date: Tue, 03 Nov 2026 19:23:05 +0000
Message-ID: <582799.patch.26d013a8df66@nixpkgs.nixlore.dev>
In-Reply-To: <582799@nixpkgs.nixlore.dev>
References: <582799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582799/commits/26d013a8df66b37a83f6c4cc242a7a4edad89eb1
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exllamav3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index 6d2f7fca74eb..63f5abdd3f20 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "exllamav3";
-  version = "1.6.2";
+  version = "1.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "turboderp-org";
     repo = "exllamav3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q13szUdWsvXagzsqFwbzTIJa0ulsNsZV78UIoPdVH9k=";
+    hash = "sha256-5ndUpO096vejSrnhOaBmOw8Uv8l0JX1o7C5w+IE0ZeE=";
   };
 
   pythonRelaxDeps = [
