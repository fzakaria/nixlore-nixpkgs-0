From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.audio-hotplug: fix meta.homepage
Date: Sun, 04 Oct 2026 19:17:13 +0000
Message-ID: <570245.patch.a9ef77990ca9@nixpkgs.nixlore.dev>
In-Reply-To: <570245@nixpkgs.nixlore.dev>
References: <570245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570245/commits/a9ef77990ca923005b5a177e5d186fd20ab8d53d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/audio-hotplug/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/audio-hotplug/default.nix b/pkgs/development/python-modules/audio-hotplug/default.nix
index efe5a48a3659..9e3d6a8508c3 100644
--- a/pkgs/development/python-modules/audio-hotplug/default.nix
+++ b/pkgs/development/python-modules/audio-hotplug/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Wrapper for Auburns' FastNoise Lite noise generation library";
-    homepage = "https://github.com/tizilogic/PyFastNoiseLite";
+    homepage = "https://github.com/ledFx/audio-hotplug";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
