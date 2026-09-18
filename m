From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opl3bankeditor: 1.5.1-unstable-2026-08-28 -> 1.5.1-unstable-2026-09-08
Date: Fri, 18 Sep 2026 14:54:45 +0000
Message-ID: <564617.patch.ff038e8d9036@nixpkgs.nixlore.dev>
In-Reply-To: <564617@nixpkgs.nixlore.dev>
References: <564617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564617/commits/ff038e8d9036c3ffc03c59a597227b2084b8f684
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index 0d82c3780ee1..08d480b5ab15 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opl3bankeditor";
-  version = "1.5.1-unstable-2026-08-28";
+  version = "1.5.1-unstable-2026-09-08";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opl3bankeditor";
-    rev = "3b21f1fedf5add6a8fb7aba9f67c44d60ef7dd4f";
+    rev = "64e4a013e3f8d612cfbc08595e09e0f3329bab16";
     fetchSubmodules = true;
-    hash = "sha256-/Lavsg2eVHJ3SSdvb2Vq5co5DYmsYKM6cBgcPK8MPKM=";
+    hash = "sha256-vKtkOGT/XxN5F1aNF0CZPbra++3TUlZQc489qB19aOk=";
   };
 
   nativeBuildInputs = [
