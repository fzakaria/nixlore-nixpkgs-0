From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noson: 5.6.13 -> 5.6.25
Date: Sun, 08 Feb 2026 19:34:43 +0000
Message-ID: <488428.patch.db5e7157732d@nixpkgs.nixlore.dev>
In-Reply-To: <488428@nixpkgs.nixlore.dev>
References: <488428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488428/commits/db5e7157732d5c550c3997209ad822a5f6eb59ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noson/package.nix b/pkgs/by-name/no/noson/package.nix
index 40f0228dfd96..e6e14de2d775 100644
--- a/pkgs/by-name/no/noson/package.nix
+++ b/pkgs/by-name/no/noson/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noson";
-  version = "5.6.13";
+  version = "5.6.25";
 
   src = fetchFromGitHub {
     owner = "janbar";
     repo = "noson-app";
     tag = finalAttrs.version;
-    hash = "sha256-XJBkPhyDPeyVrcY5Q5W9LtESuVxcbcQ8JoyOzKg+0NU=";
+    hash = "sha256-Y+kyadcrGGpqxY7y1xkYh3BMDItE2LLwT6nJ2YuHp10=";
   };
 
   nativeBuildInputs = [
