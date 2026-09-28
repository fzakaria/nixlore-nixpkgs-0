From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opl3bankeditor: 1.5.1-unstable-2026-09-08 -> 1.5.1-unstable-2026-09-28
Date: Mon, 28 Sep 2026 14:55:34 +0000
Message-ID: <567900.patch.091138a19699@nixpkgs.nixlore.dev>
In-Reply-To: <567900@nixpkgs.nixlore.dev>
References: <567900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567900/commits/091138a196996b9f2451ee8bd9b148ee8b1467c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index 08d480b5ab15..472a8924260a 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opl3bankeditor";
-  version = "1.5.1-unstable-2026-09-08";
+  version = "1.5.1-unstable-2026-09-28";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opl3bankeditor";
-    rev = "64e4a013e3f8d612cfbc08595e09e0f3329bab16";
+    rev = "5c4f5d1770f1d67a6af54fc3a5ea4e9adc9c1996";
     fetchSubmodules = true;
-    hash = "sha256-vKtkOGT/XxN5F1aNF0CZPbra++3TUlZQc489qB19aOk=";
+    hash = "sha256-BEFZzf+dtaRsAsUk0r5Fxg1oENE+wU4z4cj2L6UR2AE=";
   };
 
   nativeBuildInputs = [
