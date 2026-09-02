From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aver: 0.28.1 -> 0.30.0
Date: Wed, 02 Sep 2026 12:01:40 +0000
Message-ID: <559115.patch.5a0b1f50b20e@nixpkgs.nixlore.dev>
In-Reply-To: <559115@nixpkgs.nixlore.dev>
References: <559115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559115/commits/5a0b1f50b20e117ffc5f8f90e0edf185189b1f21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/aver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
index 4623299de089..4576ddd705d2 100644
--- a/pkgs/by-name/av/aver/package.nix
+++ b/pkgs/by-name/av/aver/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aver";
-  version = "0.28.1";
+  version = "0.30.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasisz";
     repo = "aver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xHaxfQCNLAeuvuiYVzYBjNu8f7KKojVjcnhZfpvdHTk=";
+    hash = "sha256-ncAPlJue+GGhfSB16jjTpC3V+b8Xc+9d4ITOCqywRf4=";
   };
 
-  cargoHash = "sha256-ls1whoSoEcIBWzMuEI4vnzc896oDbPjbkwLaHJpYDvQ=";
+  cargoHash = "sha256-J/X2X0HES4oZkYUKmsHFby/HhS3qXWptmbMqmExychs=";
 
   cargoBuildFlags = [
     "--workspace"
