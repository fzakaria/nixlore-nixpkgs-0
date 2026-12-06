From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-text-pthread: 2.1.0 -> 3.0.0
Date: Sun, 06 Dec 2026 08:57:00 +0000
Message-ID: <598255.patch.8b2243d220fb@nixpkgs.nixlore.dev>
In-Reply-To: <598255@nixpkgs.nixlore.dev>
References: <598255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598255/commits/8b2243d220fb9bab40133d34505487e957bbcb02
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-text-pthread/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
index c14d226932c2..243c77888649 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-text-pthread";
-  version = "2.1.0";
+  version = "3.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "norihiro";
     repo = "obs-text-pthread";
     tag = finalAttrs.version;
-    hash = "sha256-Br7cX1/7VYIruLA5107+PjTMNEFAE2P/cvmu5EuXbWI=";
+    hash = "sha256-ijyjfnYui31W7jabozNt09LE4aG+kw6JvcnzvICt6Is=";
   };
 
   nativeBuildInputs = [
