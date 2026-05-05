From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fuse3: 3.17.4 -> 3.18.2 https://github.com/libfuse/libfuse/blob/fuse-3.18.2/ChangeLog.rst https://github.com/libfuse/libfuse/compare/fuse-3.17.2...fuse-3.18.2
Date: Tue, 05 May 2026 08:37:38 +0000
Message-ID: <516786.patch.e7c432489f86@nixpkgs.nixlore.dev>
In-Reply-To: <516786@nixpkgs.nixlore.dev>
References: <516786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516786/commits/e7c432489f86d2650d6dd9bc95ea01cf46c86257
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fuse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/fuse/default.nix b/pkgs/os-specific/linux/fuse/default.nix
index 41c8e32a27ec..983bb378d7c0 100644
--- a/pkgs/os-specific/linux/fuse/default.nix
+++ b/pkgs/os-specific/linux/fuse/default.nix
@@ -14,7 +14,7 @@ in
   };
 
   fuse_3 = mkFuse {
-    version = "3.17.4";
-    hash = "sha256-G3+cBp8q8S8oLIcgWp0p+TAtzqXlKYbRSY/5Y3L7QO4=";
+    version = "3.18.2";
+    hash = "sha256-QArQMSStVxwUo6CgU2JlXBdFWjzlGXfZk1AVGLGeE70=";
   };
 }
