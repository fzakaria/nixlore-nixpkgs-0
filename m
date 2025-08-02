From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aligator: 0.14.0 -> 0.15.0
Date: Sat, 02 Aug 2025 07:19:52 +0000
Message-ID: <430299.patch.27c9f0748771@nixpkgs.nixlore.dev>
In-Reply-To: <430299@nixpkgs.nixlore.dev>
References: <430299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430299/commits/27c9f0748771dc13430e0a4a9b31b8bde423b750
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Simple-Robotics/aligator/compare/refs/tags/v0.14.0...refs/tags/v0.15.0

Changelog: https://github.com/Simple-Robotics/aligator/blob/v0.15.0/CHANGELOG.md
---
 pkgs/by-name/al/aligator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 4b21d4326b45..9b4057e58267 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aligator";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "aligator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SkhFV/a3A6BqzoicQa7MUgsEuDzd+JfgYvL4ztHg/K0=";
+    hash = "sha256-x9vOj5Dy2SaQOLBCM13wZ/4SxgBz+99K/UxJqhKTg3c=";
   };
 
   outputs = [
