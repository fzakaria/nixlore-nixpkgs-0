From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.32.0 -> 3.32.1
Date: Sat, 07 Nov 2026 17:07:32 +0000
Message-ID: <584579.patch.ee035139c0f4@nixpkgs.nixlore.dev>
In-Reply-To: <584579@nixpkgs.nixlore.dev>
References: <584579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584579/commits/ee035139c0f42311e45f30845be5c274c2465f4d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2cfe289ec4d4cb3acfb370f5fca8b7ffc3b9fbac)
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 017534811265..ddf37b0dc93c 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -70,13 +70,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.32.0";
+  version = "3.32.1";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-7VA1ZQxqt/bIjGh5YGNHfuSXXcWZB7F9Iy1d/iAlRVA=";
+    hash = "sha256-7Bk0Gh09/friNKqs9D7sNfVIZuYjXSs9fbnPD5MiLiE=";
   };
 
   postPatch = ''
