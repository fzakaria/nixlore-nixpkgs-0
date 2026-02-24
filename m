From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper-bridge-manager: 0.13.0 -> 0.14.0
Date: Tue, 24 Feb 2026 17:46:03 +0000
Message-ID: <493731.patch.87d734529575@nixpkgs.nixlore.dev>
In-Reply-To: <493731@nixpkgs.nixlore.dev>
References: <493731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493731/commits/87d73452957533a29b64e949fe99d45e90d3a1f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper-bridge-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beeper-bridge-manager/package.nix b/pkgs/by-name/be/beeper-bridge-manager/package.nix
index b32d50706438..0590b8b3db19 100644
--- a/pkgs/by-name/be/beeper-bridge-manager/package.nix
+++ b/pkgs/by-name/be/beeper-bridge-manager/package.nix
@@ -8,20 +8,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "bbctl";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "beeper";
     repo = "bridge-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bNnansZNshWp70LQQsa6+bS+LJxpCzdTkL2pX+ksrP0=";
+    hash = "sha256-sajgG0Ep6CDlAQRNzgRFHDMX3N1PyCZr6DI+3EkZxzg=";
   };
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
-  vendorHash = "sha256-yTNUxwnulQ+WbHdQbeNDghH4RPXurQMIgKDyXfrMxG8=";
+  vendorHash = "sha256-U3RwcMAeLVob4K5YAM5w4rqNA2hSX1uIXwFmpYKxzIU=";
 
   postInstall = ''
     wrapProgram $out/bin/bbctl \
