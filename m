From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stormlib: 9.30 -> 9.40
Date: Sat, 22 Nov 2025 08:23:18 +0000
Message-ID: <463947.patch.3f8f28c576b0@nixpkgs.nixlore.dev>
In-Reply-To: <463947@nixpkgs.nixlore.dev>
References: <463947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463947/commits/3f8f28c576b0a37476c79343da01e28ca729f4ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stormlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
index 99a4ee90d9af..0cc584bdb156 100644
--- a/pkgs/by-name/st/stormlib/package.nix
+++ b/pkgs/by-name/st/stormlib/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stormlib";
-  version = "9.30";
+  version = "9.40";
 
   src = fetchFromGitHub {
     owner = "ladislav-zezula";
     repo = "StormLib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gW3jR9XnBo5uEORu12TpGsUMFAS4w5snWPA/bIUt9UY=";
+    hash = "sha256-yjuoWGhCcMnk4FyrFO4TiyRGk322LsHNQZHzynGWhQ8=";
   };
 
   nativeBuildInputs = [
