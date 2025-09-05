From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libwebm: 1.0.0.31 -> 1.0.0.32
Date: Fri, 05 Sep 2025 12:23:46 +0000
Message-ID: <440411.patch.b97457fad599@nixpkgs.nixlore.dev>
In-Reply-To: <440411@nixpkgs.nixlore.dev>
References: <440411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440411/commits/b97457fad59981703d1f901bc6e50208a7756e0b
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/webmproject/libwebm/compare/libwebm-1.0.0.31...libwebm-1.0.0.32
---
 pkgs/by-name/li/libwebm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwebm/package.nix b/pkgs/by-name/li/libwebm/package.nix
index 6a584a58cd50..c2660df0aa0e 100644
--- a/pkgs/by-name/li/libwebm/package.nix
+++ b/pkgs/by-name/li/libwebm/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwebm";
-  version = "1.0.0.31";
+  version = "1.0.0.32";
 
   src = fetchFromGitHub {
     owner = "webmproject";
     repo = "libwebm";
     tag = "libwebm-${finalAttrs.version}";
-    hash = "sha256-+ayX33rcX/jkewsW8WrGalTe9X44qFBHOrIYTteOQzc=";
+    hash = "sha256-SxDGt7nPVkSxwRF/lMmcch1h+C2Dyh6GZUXoZjnXWb4=";
   };
 
   patches = [
