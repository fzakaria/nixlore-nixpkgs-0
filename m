From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp: 1141-e637c7b -> 1203-da1c031
Date: Sun, 06 Dec 2026 20:35:03 +0000
Message-ID: <598448.patch.b82aa1d35c46@nixpkgs.nixlore.dev>
In-Reply-To: <598448@nixpkgs.nixlore.dev>
References: <598448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598448/commits/b82aa1d35c462bfe00ebd90f4f78669e9b3bc82e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 1ec25ce8253f..1192b2b36109 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -44,7 +44,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
-  version = "1141-e637c7b";
+  version = "1203-da1c031";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "leejet";
     repo = "stable-diffusion.cpp";
     tag = "master-${finalAttrs.version}";
-    hash = "sha256-sOX5MOl7XvVL+PYuSM97azKtfZkthPJNuYQdt5nm72o=";
+    hash = "sha256-GCpGnp7HBDQB0H6TP7NdgOsHXykCSwceBYaA8G4N9sk=";
     fetchSubmodules = true;
   };
 
