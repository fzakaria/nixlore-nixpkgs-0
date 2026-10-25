From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] alist: mark broken due to fuse2 removal
Date: Sun, 25 Oct 2026 14:53:28 +0000
Message-ID: <578828.patch.dba6655733fd@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/dba6655733fde54e0ae9e6a8a9bed71d7ca5edab
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index 788d34bca691..f4bb33e89fd8 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -103,6 +103,7 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
+    broken = true; # stuck on fuse2
     description = "File list/WebDAV program that supports multiple storages";
     homepage = "https://github.com/AlistGo/alist";
     changelog = "https://github.com/AlistGo/alist/releases/tag/v${finalAttrs.version}";
