From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windowtolayer: 0.3.1 -> 0.4.0
Date: Sun, 27 Sep 2026 09:20:03 +0000
Message-ID: <567390.patch.bec029e537ea@nixpkgs.nixlore.dev>
In-Reply-To: <567390@nixpkgs.nixlore.dev>
References: <567390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567390/commits/bec029e537ea44fe65653f5be193ff5fc0d35f1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windowtolayer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
index c78d12cb4d8a..2982d5ca29a8 100644
--- a/pkgs/by-name/wi/windowtolayer/package.nix
+++ b/pkgs/by-name/wi/windowtolayer/package.nix
@@ -8,17 +8,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "windowtolayer";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
     repo = "windowtolayer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TUet9DqLMsY34Mb9t4IKr3Z/JxrPgvufzanHI4D9dZg=";
+    hash = "sha256-zoe0rrjoS3h/MnQhUVCRTIifRMUN7JZmdgQ/8cRapJk=";
   };
 
-  cargoHash = "sha256-MqcutNzorDeYoGKWFbCzIrNuo1w2vwnGEFOuooZwPgk=";
+  cargoHash = "sha256-Y+8v7Q9vs3f5MttFED9Ym6+WS1W0RcPTpDMKcESNRtY=";
 
   nativeBuildInputs = [
     python3
