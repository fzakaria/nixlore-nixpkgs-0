From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] xfce4-session: 4.20.3 -> 4.20.4
Date: Tue, 03 Mar 2026 12:09:41 +0000
Message-ID: <496192.patch.1644ad045d86@nixpkgs.nixlore.dev>
In-Reply-To: <496192@nixpkgs.nixlore.dev>
References: <496192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496192/commits/1644ad045d862de87d1202f02a6f783e6bcbf5ee
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-session/-/compare/xfce4-session-4.20.3...xfce4-session-4.20.4
---
 pkgs/by-name/xf/xfce4-session/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-session/package.nix b/pkgs/by-name/xf/xfce4-session/package.nix
index 05dbbb9848b3..01de6eb316e4 100644
--- a/pkgs/by-name/xf/xfce4-session/package.nix
+++ b/pkgs/by-name/xf/xfce4-session/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-session";
-  version = "4.20.3";
+  version = "4.20.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "xfce";
     repo = "xfce4-session";
     tag = "xfce4-session-${finalAttrs.version}";
-    hash = "sha256-HfVspmAkjuGgoI87VHNHFGZP17ZA0b31llY93gUtWxs=";
+    hash = "sha256-mL5fOWJtpkpskBQmyYhcVRzGJlzAHsvtcy4j3DceOBE=";
   };
 
   nativeBuildInputs = [
