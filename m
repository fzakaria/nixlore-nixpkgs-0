From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pcloud: 2.1.1 -> 2.2.1
Date: Tue, 11 Aug 2026 17:31:59 +0000
Message-ID: <551560.patch.e13e07938c7e@nixpkgs.nixlore.dev>
In-Reply-To: <551560@nixpkgs.nixlore.dev>
References: <551560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551560/commits/e13e07938c7e3ce68ad5d0be386a677e9e4f6736
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changelog:

  - This update adds context menu integration for Nautilus, Caja, Nemo, Dolphin and Thunar file
    managers. We've also fixed an issue where the AppImage failed to launch after being renamed,
    along with additional improvements for a smoother experience.

(cherry picked from commit 211dfafe1a5ba5e2997dc63c5b2b9ee0581cd74d)
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 4bae20000ae1..8bccfa2d2a70 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -41,13 +41,13 @@
 
 let
   pname = "pcloud";
-  version = "2.1.1";
-  code = "XZtwII5Zjf5noLYtDwJ1qkyAXaqujuvVKBbX";
+  version = "2.2.1";
+  code = "XZopbc5ZpqOBs9mkVRk4zDHD7TjDJpQBcfzk";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-x7nlJ/kLfEbEKUso8p0dj3WM6o0EsQ0ZBaTnaxxuI6s=";
+    hash = "sha256-/T2AcvK2pxu+/f1ehheSE4CaXMobzdbA+AJ6SKQowVw=";
   };
 
 in
