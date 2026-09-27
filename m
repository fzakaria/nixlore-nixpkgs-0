From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 2.2.1 -> 2.3.0
Date: Sun, 27 Sep 2026 00:11:19 +0000
Message-ID: <567289.patch.b89ad69f064c@nixpkgs.nixlore.dev>
In-Reply-To: <567289@nixpkgs.nixlore.dev>
References: <567289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567289/commits/b89ad69f064c00726f5ed99ad4ee4122141b0136
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release notes:

> 2.3.0(23/09/2026)
> This version brings pCloud's document editing feature, available in the context (right-click) menu for premium and business users. It also introduces a new way to manage items that failed to upload or download, by allowing you to take actions for the specific item.
> Heads-up: File manager restart will be required for the document editing option to appear in the right-click menu.
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index a408cb652bb5..cae3619d0626 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -41,13 +41,13 @@
 
 let
   pname = "pcloud";
-  version = "2.2.1";
-  code = "XZopbc5ZpqOBs9mkVRk4zDHD7TjDJpQBcfzk";
+  version = "2.3.0";
+  code = "XZrYdRJZLS6RF4kf6Jy6GFr4jqkc4S34Rlgy";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-/T2AcvK2pxu+/f1ehheSE4CaXMobzdbA+AJ6SKQowVw=";
+    hash = "sha256-aeZHTtqw7ml8k1GZt013WG3GFVXfIzGhEDdBKMkzpj4=";
   };
 
 in
