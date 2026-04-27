From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.jurialmunkey: 0.2.29 -> 0.2.35
Date: Mon, 27 Apr 2026 14:11:48 +0000
Message-ID: <514041.patch.516a56840ee2@nixpkgs.nixlore.dev>
In-Reply-To: <514041@nixpkgs.nixlore.dev>
References: <514041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514041/commits/516a56840ee24b8e29ed14a4f681a318efac906a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/jurialmunkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
index a12e92e43ecf..d52a6d2e0880 100644
--- a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
+++ b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
@@ -9,13 +9,13 @@
 buildKodiAddon rec {
   pname = "jurialmunkey";
   namespace = "script.module.jurialmunkey";
-  version = "0.2.29";
+  version = "0.2.35";
 
   src = fetchFromGitHub {
     owner = "jurialmunkey";
     repo = namespace;
     rev = "v${version}";
-    hash = "sha256-qVS3vwYFicDXZ8ls/5MfZL8iwmz+CAwB6ZWUV4Zjmbw=";
+    hash = "sha256-3qcLh1vZ4Y7Sf5NHl4j6cmb+n6KodwOBjmBmHLDinCY=";
   };
 
   propagatedBuildInputs = [
