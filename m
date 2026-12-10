From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-vaapi-driver: 0.0.18 -> 0.0.19
Date: Thu, 10 Dec 2026 15:57:41 +0000
Message-ID: <600390.patch.476f39f6482e@nixpkgs.nixlore.dev>
In-Reply-To: <600390@nixpkgs.nixlore.dev>
References: <600390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600390/commits/476f39f6482e52658d54b30785586e15a2797121
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nvidia-vaapi-driver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
index 8229bf24d429..da5e9d962fd8 100644
--- a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
+++ b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nvidia-vaapi-driver";
-  version = "0.0.18";
+  version = "0.0.19";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "elFarto";
     repo = "nvidia-vaapi-driver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cEEPRKoWtNXk8LsDbkhNjnIY7UD1rfYbv2Q6ThG0YLg=";
+    hash = "sha256-UBrQMVqATt/T/gNuPcZN/Z6ftFHIV/WmlQ8Ug43TAo0=";
   };
 
   patches = [
