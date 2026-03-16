From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.glaxnimate: 0.5.80 -> 0.6.0
Date: Mon, 16 Mar 2026 21:44:03 +0000
Message-ID: <500524.patch.8e143bdbcbee@nixpkgs.nixlore.dev>
In-Reply-To: <500524@nixpkgs.nixlore.dev>
References: <500524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500524/commits/8e143bdbcbee0d0dad3a68637ed276af01631457
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/glaxnimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/glaxnimate/default.nix b/pkgs/kde/misc/glaxnimate/default.nix
index 310d9d9d4185..130589b0f34f 100644
--- a/pkgs/kde/misc/glaxnimate/default.nix
+++ b/pkgs/kde/misc/glaxnimate/default.nix
@@ -14,7 +14,7 @@
 
 mkKdeDerivation rec {
   pname = "glaxnimate";
-  version = "0.5.80";
+  version = "0.6.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
@@ -22,7 +22,7 @@ mkKdeDerivation rec {
     repo = "glaxnimate";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-+4vvp9nxtpKUOojgQL9T5Eyv9eMCGGwmDAex91XPwyA=";
+    hash = "sha256-hHAe/xF6QDjiC2JqCUB1FngLsMSelMqEdHjXJwjTVjk=";
   };
 
   extraBuildInputs = [
