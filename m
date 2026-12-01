From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shimmy: 2.0.1 -> 2.1.0
Date: Tue, 01 Dec 2026 02:28:15 +0000
Message-ID: <595910.patch.67023bb4acf4@nixpkgs.nixlore.dev>
In-Reply-To: <595910@nixpkgs.nixlore.dev>
References: <595910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595910/commits/67023bb4acf4ac67b222823fadacddb4e2612de8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shimmy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shimmy/default.nix b/pkgs/development/python-modules/shimmy/default.nix
index d807cb51fb98..9889363ae026 100644
--- a/pkgs/development/python-modules/shimmy/default.nix
+++ b/pkgs/development/python-modules/shimmy/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shimmy";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Shimmy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vMVvD/UNzGs6igYskQ/L+yt0v5kdjOVal0sfaTkirsU=";
+    hash = "sha256-wpsF9hBFW3Vk4moVvpg8IRo1AV8OWOF3osxRymPHJUM=";
   };
 
   build-system = [
