From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcomps: 0.1.24 -> 0.1.25
Date: Tue, 10 Nov 2026 15:26:58 +0000
Message-ID: <586184.patch.0832493fd8e8@nixpkgs.nixlore.dev>
In-Reply-To: <586184@nixpkgs.nixlore.dev>
References: <586184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586184/commits/0832493fd8e8a12d9e4e48f4ed41e1e5b5db44d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcomps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcomps/package.nix b/pkgs/by-name/li/libcomps/package.nix
index 5d24b6922fe4..7f93d953b226 100644
--- a/pkgs/by-name/li/libcomps/package.nix
+++ b/pkgs/by-name/li/libcomps/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcomps";
-  version = "0.1.24";
+  version = "0.1.25";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rpm-software-management";
     repo = "libcomps";
     rev = finalAttrs.version;
-    hash = "sha256-O60+k3ZnSfP+wFI55s/WfgrPbvu52uXZh88Ebg3Nf+c=";
+    hash = "sha256-6Tv3ixNxsqiAJPadR4paRrd3ACjNrNnVHruw1TuXuLY=";
   };
 
   patches = [
