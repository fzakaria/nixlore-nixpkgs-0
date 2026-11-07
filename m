From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycorrhiza: 1.15.1 -> 1.16.0
Date: Sat, 07 Nov 2026 14:38:38 +0000
Message-ID: <584517.patch.dd7754ba18b3@nixpkgs.nixlore.dev>
In-Reply-To: <584517@nixpkgs.nixlore.dev>
References: <584517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584517/commits/dd7754ba18b3dcfacd3d68c558ad1fbe1cbb5e97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycorrhiza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mycorrhiza/package.nix b/pkgs/by-name/my/mycorrhiza/package.nix
index a688562270d4..3a618774b6f1 100644
--- a/pkgs/by-name/my/mycorrhiza/package.nix
+++ b/pkgs/by-name/my/mycorrhiza/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mycorrhiza";
-  version = "1.15.1";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "bouncepaw";
     repo = "mycorrhiza";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Cgf2YtAatfKWxhe4xAqNRB4ktsGs3ONi5XqbjcZwzTw=";
+    sha256 = "sha256-8xkJSZhHvznfRpoEMdCRL7n35B83BncAEsf3lFsAkuk=";
   };
 
-  vendorHash = "sha256-UQT6BvJT26NViZDyh6yokgW18ptMiGCSf7CgMqtD9Oc=";
+  vendorHash = "sha256-6CR28JXjnXIBrsruHqXIFfBXFl3NXlOj5/ESjuDJxcE=";
 
   subPackages = [ "." ];
 
