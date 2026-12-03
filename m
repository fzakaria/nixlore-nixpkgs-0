From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nova-password: 0.5.11 -> 0.5.12
Date: Thu, 03 Dec 2026 16:42:52 +0000
Message-ID: <597108.patch.3771575389e0@nixpkgs.nixlore.dev>
In-Reply-To: <597108@nixpkgs.nixlore.dev>
References: <597108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597108/commits/3771575389e0f220faa8ea9eb741183e92338a3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nova-password/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nova-password/package.nix b/pkgs/by-name/no/nova-password/package.nix
index edf02bcf0117..308e9213c7d6 100644
--- a/pkgs/by-name/no/nova-password/package.nix
+++ b/pkgs/by-name/no/nova-password/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nova-password";
-  version = "0.5.11";
+  version = "0.5.12";
 
   src = fetchFromGitHub {
     owner = "sapcc";
     repo = "nova-password";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qWpZChgND4M4x1L0/38DSeJyJ0jKkDttzfWzAukROgo=";
+    hash = "sha256-imVRFs5ldo5Dkmq//BKz5W3stwLfeTmasWxx8B/SoO8=";
   };
 
-  vendorHash = "sha256-s0Abw8lCL3hzil+m/K6CZqVNycnP669Uhv4l4nkMSfc=";
+  vendorHash = "sha256-slxpYkCnCEas8PicfOkFE/mO2DdlOzLlV82G1Wi0Kyw=";
 
   meta = {
     description = "Decrypt the admin password generated for the VM in OpenStack";
