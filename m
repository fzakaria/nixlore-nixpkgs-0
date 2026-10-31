From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decker: 1.71 -> 1.73
Date: Sat, 31 Oct 2026 00:45:44 +0000
Message-ID: <581208.patch.230c0fddc5bb@nixpkgs.nixlore.dev>
In-Reply-To: <581208@nixpkgs.nixlore.dev>
References: <581208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581208/commits/230c0fddc5bb8990af01af3142646bbcfbd7880c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decker/package.nix b/pkgs/by-name/de/decker/package.nix
index a897a26ad056..3d5102a0543a 100644
--- a/pkgs/by-name/de/decker/package.nix
+++ b/pkgs/by-name/de/decker/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "decker";
-  version = "1.71";
+  version = "1.73";
 
   src = fetchFromGitHub {
     owner = "JohnEarnest";
     repo = "Decker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DRWKh92ddGMqMeCZGoKfc96VqYFv4WEA2QFfwHYMC9s=";
+    hash = "sha256-crNHQbY3gC8hZd0OFJp9TTE+KtOWfjYtJGh9ecAjtLo=";
   };
 
   buildInputs = [
