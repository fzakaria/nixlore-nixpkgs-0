From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezquake: 3.6.8 -> 3.6.9
Date: Mon, 09 Mar 2026 04:52:17 +0000
Message-ID: <498123.patch.d3ea1635ca9c@nixpkgs.nixlore.dev>
In-Reply-To: <498123@nixpkgs.nixlore.dev>
References: <498123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498123/commits/d3ea1635ca9ca71e21642784f9f94b313459b054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezquake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ez/ezquake/package.nix b/pkgs/by-name/ez/ezquake/package.nix
index 4506bdb27ddf..eca7f4f8f39e 100644
--- a/pkgs/by-name/ez/ezquake/package.nix
+++ b/pkgs/by-name/ez/ezquake/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ezquake";
-  version = "3.6.8";
+  version = "3.6.9";
 
   src = fetchFromGitHub {
     owner = "QW-Group";
     repo = "ezquake-source";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-BIkBl6ncwo0NljuqOHJ3yQeDTcClh5FGssdFsKUjN90=";
+    hash = "sha256-AJe7ZvF88gKrW6IsTLpYI7RmzetFGZifntHzX7aNcG4=";
   };
 
   nativeBuildInputs = [
