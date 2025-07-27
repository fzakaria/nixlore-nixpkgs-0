From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.jurialmunkey: 0.2.28 -> 0.2.29
Date: Sun, 27 Jul 2025 07:46:05 +0000
Message-ID: <428796.patch.4c0485bf6bda@nixpkgs.nixlore.dev>
In-Reply-To: <428796@nixpkgs.nixlore.dev>
References: <428796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428796/commits/4c0485bf6bda8144587cd305fa7c425baed43df6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/jurialmunkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
index 537712ebf357..3df2d5a8cee7 100644
--- a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
+++ b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
@@ -9,13 +9,13 @@
 buildKodiAddon rec {
   pname = "jurialmunkey";
   namespace = "script.module.jurialmunkey";
-  version = "0.2.28";
+  version = "0.2.29";
 
   src = fetchFromGitHub {
     owner = "jurialmunkey";
     repo = namespace;
     rev = "v${version}";
-    hash = "sha256-3bT1mFzY28r3tzb5zrLKwLs83uotfKezI020SetJuso=";
+    hash = "sha256-qVS3vwYFicDXZ8ls/5MfZL8iwmz+CAwB6ZWUV4Zjmbw=";
   };
 
   propagatedBuildInputs = [
