From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdnf: 0.75.0 -> 0.76.0
Date: Thu, 17 Sep 2026 07:45:38 +0000
Message-ID: <564136.patch.ae5c9c1ed8cb@nixpkgs.nixlore.dev>
In-Reply-To: <564136@nixpkgs.nixlore.dev>
References: <564136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564136/commits/ae5c9c1ed8cbcd197d1d6fa99f8273dca490aff7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdnf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdnf/package.nix b/pkgs/by-name/li/libdnf/package.nix
index 56bbf5b075ca..042257fa5d6d 100644
--- a/pkgs/by-name/li/libdnf/package.nix
+++ b/pkgs/by-name/li/libdnf/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdnf";
-  version = "0.75.0";
+  version = "0.76.0";
 
   outputs = [
     "out"
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rpm-software-management";
     repo = "libdnf";
     tag = finalAttrs.version;
-    hash = "sha256-ujkJVeI6wgapTW1DBIhj4F/rXJFBb+KdREpc5jfU124=";
+    hash = "sha256-KbEPWiIhY8MRZhUpqiHdh32lJcyeFHvkQdBuYq0OFSQ=";
   };
 
   nativeBuildInputs = [
