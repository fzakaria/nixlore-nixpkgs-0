From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gn_0-unstable-2026-05-27: init at 0-unstable-2026-05-27
Date: Sat, 01 Aug 2026 08:40:34 +0000
Message-ID: <548010.patch.fa48379b2d96@nixpkgs.nixlore.dev>
In-Reply-To: <548010@nixpkgs.nixlore.dev>
References: <548010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548010/commits/fa48379b2d9655495e3951950cc6819e2b9904ff
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: This is the default version on master
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/top-level/all-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e96792778a8..e6af3ea3b481 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5066,6 +5066,17 @@ with pkgs;
 
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
+  gn_0-unstable-2026-05-27 =
+    (gn.override {
+      version = "0-unstable-2026-05-27";
+      rev = "3357c4f51b1a9e676378c695dd9c7e9911c35ee6";
+      hash = "sha256-/1A+DkzAQj2zGPe/A/G0Z3VrYJXUxq4Hd/+d/o5p3G8=";
+    }).overrideAttrs
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      };
+
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
   inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
