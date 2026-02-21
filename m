From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chcase: 2.3.0 -> 2.4.0
Date: Sat, 21 Feb 2026 14:47:37 +0000
Message-ID: <492796.patch.7d976e9598c0@nixpkgs.nixlore.dev>
In-Reply-To: <492796@nixpkgs.nixlore.dev>
References: <492796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492796/commits/7d976e9598c0e0f72c631e56d33a28cc85a457ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chcase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chcase/package.nix b/pkgs/by-name/ch/chcase/package.nix
index 59d782edfc26..419062827102 100644
--- a/pkgs/by-name/ch/chcase/package.nix
+++ b/pkgs/by-name/ch/chcase/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chcase";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "chcase";
     tag = finalAttrs.version;
-    hash = "sha256-3TuAnuWV3Sm1T76Go4NWe2eA55ImR1TFYoCUnqfp9DE=";
+    hash = "sha256-nvvfmw4tM3LuBAg503wu+EPg6iOLgd5XJ/ncdonbGnA=";
   };
 
   nativeBuildInputs = [
